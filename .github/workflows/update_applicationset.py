#!/usr/bin/env python3

import os
import sys
import json
import yaml
import logging
import shutil
import re

logging.basicConfig(level=logging.INFO)
logger = logging.getLogger(__name__)

def load_payload():
    with open('payload.json', 'r') as f:
        payload = json.load(f)
    return payload

def sanitize_name(name):
    # Replace spaces and special characters with '-'
    sanitized = re.sub(r'[^a-zA-Z0-9\-]+', '-', name)
    # Convert to lowercase
    sanitized = sanitized.lower()
    # Trim '-' from start and end
    sanitized = sanitized.strip('-')
    return sanitized

def create_preview_environment(payload):
    app_name = payload['app_name']
    version = payload['version']
    base_project_domain = payload['base_project_domain']
    pr_number = str(payload['pr_number'])
    plain_image_name = payload['plain_image_name']
    pr_title = payload['pr_title']
    # Sanitize pr_title for use in resource names
    sanitized_pr_title = sanitize_name(pr_title)
    appset_name = f"{app_name}-pr-{pr_number}-{sanitized_pr_title}"
    hostname = f"{appset_name}.{base_project_domain}"

    overlay_dir = os.path.join("kubeapps", app_name, "overlays", f"preview-{pr_number}")
    logger.info(f"Creating overlay directory at {overlay_dir}")

    # Ensure the overlay directory is created
    os.makedirs(overlay_dir, exist_ok=True)

    # Create kustomization.yaml
    kustomization = {
        'apiVersion': 'kustomize.config.k8s.io/v1beta1',
        'kind': 'Kustomization',
        'resources': ['../../base'],
        'images': [{
            'name': plain_image_name,
            'newName': plain_image_name,
            'newTag': version
        }],
        'nameSuffix': f'-preview-{pr_number}',
        'namespace': f'{app_name}-preview-{pr_number}',
        'patches': [
            {
                'target': {
                    'group': 'networking.k8s.io',
                    'version': 'v1',
                    'kind': 'Ingress',
                    'name': f'{app_name}-ingress'
                },
                'path': 'ingress-patch.json'
            },
            {
                'path': 'rollout-patch.json',  # Specify the path to the JSON patch file
                'target': {
                    'kind': 'Rollout',
                    'name': f'{app_name}-rollout'
                }
            }
        ]
    }

    kustomization_file = os.path.join(overlay_dir, 'kustomization.yaml')
    with open(kustomization_file, 'w') as f:
        yaml.dump(kustomization, f, sort_keys=False)
    logger.info(f"Created kustomization.yaml at {kustomization_file}")

    # Create ingress-patch.json
    ingress_patch = [
        {
            "op": "replace",
            "path": "/spec/rules/0/host",
            "value": hostname
        }
    ]

    ingress_patch_file = os.path.join(overlay_dir, 'ingress-patch.json')
    with open(ingress_patch_file, 'w') as f:
        json.dump(ingress_patch, f, indent=2)
    logger.info(f"Created ingress-patch.json at {ingress_patch_file}")

    # Create rollout-patch.json
    rollout_patch = [
        {
            "op": "replace",
            "path": "/spec/template/spec/imagePullSecrets/0/name",
            "value": f"harbor-bot-preview-{pr_number}"
        },
        {
            "op": "replace",
            "path": "/spec/template/spec/containers/0/envFrom/0/configMapRef/name",
            "value": f"{app_name}-config-preview-{pr_number}"
        },
        {
            "op": "replace",
            "path": "/spec/template/spec/containers/0/envFrom/1/secretRef/name",
            "value": f"{app_name}-secret-preview-{pr_number}"
        }
    ]
    rollout_patch_file = os.path.join("kubeapps", app_name, "overlays", f"preview-{pr_number}", 'rollout-patch.json')
    with open(rollout_patch_file, 'w') as f:
        json.dump(rollout_patch, f, indent=2)
    logger.info(f"Created rollout-patch.json at {rollout_patch_file}")

    # Update ApplicationSet
    pr_generator_file = os.path.join('environments', 'preview', 'pr-generator.yaml')
    with open(pr_generator_file, 'r') as f:
        pr_generator = yaml.safe_load(f)


    element = {
        'appName': app_name,
        'prNumber': pr_number,
        'appsetName': appset_name
    }

    elements = pr_generator['spec']['generators'][0]['list'].get('elements', [])

    # Avoid duplicates
    if not any(e['appsetName'] == appset_name for e in elements):
        elements.append(element)
        pr_generator['spec']['generators'][0]['list']['elements'] = elements
        with open(pr_generator_file, 'w') as f:
            yaml.dump(pr_generator, f, sort_keys=False)
        logger.info(f"Updated ApplicationSet at {pr_generator_file}")
    else:
        logger.info(f"ApplicationSet {appset_name} is already in the ApplicationSet")

def delete_preview_environment(payload):
    app_name = payload['app_name']
    pr_number = str(payload['pr_number'])
    pr_title = payload.get('pr_title', '')
    sanitized_pr_title = sanitize_name(pr_title)

    overlay_dir = os.path.join("kubeapps", app_name, "overlays", f"preview-{pr_number}")
    if os.path.exists(overlay_dir):
        # Remove the overlay directory
        shutil.rmtree(overlay_dir)
        logger.info(f"Removed overlay directory at {overlay_dir}")
    else:
        logger.warning(f"Overlay directory {overlay_dir} does not exist")

    # Update ApplicationSet
    pr_generator_file = os.path.join('environments', 'preview', 'pr-generator.yaml')
    with open(pr_generator_file, 'r') as f:
        pr_generator = yaml.safe_load(f)

    appset_name = f"{app_name}-pr-{pr_number}-{sanitized_pr_title}"

    elements = pr_generator['spec']['generators'][0]['list'].get('elements', [])
    new_elements = [e for e in elements if e['appsetName'] != appset_name]
    pr_generator['spec']['generators'][0]['list']['elements'] = new_elements

    with open(pr_generator_file, 'w') as f:
        yaml.dump(pr_generator, f, sort_keys=False)
    logger.info(f"Updated ApplicationSet at {pr_generator_file}")

def main():
    if len(sys.argv) != 2 or sys.argv[1] not in ['create', 'delete']:
        print("Usage: handle_preview.py [create|delete]")
        sys.exit(1)

    action = sys.argv[1]
    payload = load_payload()

    if action == 'create':
        create_preview_environment(payload)
    elif action == 'delete':
        delete_preview_environment(payload)

if __name__ == '__main__':
    main()