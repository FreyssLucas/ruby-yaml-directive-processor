# YAML Directive Processor

## Aim

Aim of that repository is to design a tool allowing to apply directives onto YAML files.

## How to use it ?

    bin/yaml_directive_processor <source.yaml> [destination.yaml]

Read the source YAML file, apply all the directives it contains, and write the
result to the destination filepath — or to the standard output when no
destination is given. Exits with a non-zero status and an error message on
stderr when the source file does not exist or a directive fails.

Generate the documentation of all directives as an AsciiDoc document (name,
description, example and result for each directive):

    bin/yaml_directive_documentation [destination.adoc]

The document is written to the destination filepath — or to doc/directives.adoc
when no destination is given, or to the standard output when the destination
is '-'. Each example result is computed by actually processing the example.

## How to test it ?

From the `yaml_directive_processor/` folder, launch:

    ruby -r minitest/autorun test/test_all.rb