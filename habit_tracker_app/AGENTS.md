# References

Where you can find additional information
- ../docs/architecture - tech stack
- ../docs/project.md - main functionalities
- ../docs/ui_system - the description of ui system: colors, fonts etc

# Source of truth

The source of truth for the content of screens, layout of components, logic and behavior is placed in the ../docs/features files. These files are the first class citizens of this repository.

When doing any change to the application, first ALWAYS check if there is any description that needs an update in the features. The main rule is that each change to the application logic needs to be reflected in the feature files. ALWAYS show the user changes that you want to do to these files and ask for approval.

# Running the project

NEVER run the tests to verify if the changes are correct, the user will test it by himself