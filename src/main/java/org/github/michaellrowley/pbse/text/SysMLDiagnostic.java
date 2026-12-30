package org.github.michaellrowley.pbse.text;

public record SysMLDiagnostic(
    int line,
    int character,
    String severity,
    String message
) {
}
