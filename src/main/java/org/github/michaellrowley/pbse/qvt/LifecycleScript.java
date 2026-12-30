package org.github.michaellrowley.pbse.qvt;

import java.util.List;

public record LifecycleScript(
    String name,
    List<LifecycleOperation> operations,
    List<String> diagnostics
) {
}
