# Redmine Cross Project Version Custom Field

Plugin for Redmine that adds a custom field type allowing a Version to reference a Version from another project.

Instead of storing a plain ID, the filed displays the name of refenced version as a clickable link in the Version view.

## Features
- Adds a new custom field format: `cross_project_version`
- Allows selecting versions from another project
- Displays the selected version as a link to that version
- Works in Version overview and show views
- Supports configuration per custom field

### Example display in Redmine:
Linked Release: Releaase 2.1.3.7 (clickable link)

## Requirements
- Redminne 5.x or 6.x 
- Ruby compatible with your Redmine installation
- Rails version bundled with Redmine

## Compatibility

| Redmine | Status |
|-------|-------|
| 6.x | supported |
| 5.x | supported |
| < 5 | not tested |

## Installation
1. Clone the plugin into your Redmine plugins directory
```
git clone https://github.com/Barto-Paja/redmine_cross_project_version_cf
```
2. Run database migrations:
```
bundle exec rake redmine:plugins:migrate RAILS_ENV=production
```
3. Restart your Redmine application.

## Configuration
1. Go to:
```
Administration -> Custom fields -> Versions
```
2. Create a new custom field.
3. Select the format:
```
Cross Project Version
```
4. Choose the source project whose versions should be avaible for selection.

## Usage
When editing a version:
- The custom field will display a dropdown list of versions from the configured project.
- After saving, the field will show the selected version name with a link to that version.

This allows creating relationships between releases across diffrenet projects and quickly navigating between them.

### Example
Linked version: Platform Release 2.1.3.7

Clicking the link will navigate directly to the referenced version.

## Development Notes
The plugin hooks into Redmine;s `FieldFormat::List` and overrides `formated_value` to properly render the version link in vievs like:
- `versions/show`
- `versions/_overview`

Internally the selected version is stored as its ID in the custom field value. During rendering the plugin resolves the ID to a `Version` object and outputs a *link to the referenced version*.

## License
Licensed under the *Apache License 2.0*
See the `LICENSE` file for details.