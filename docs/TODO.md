# Project Setup

- [x] Create initial `build.zig` with `core`, `math`, `platform` modules.
- [x] Link `core`, `math`, `platform` modules to `ZIG_engine` in `build.zig`.
- [ ] Implement `init` and `deinit` functions with `allocator: std.mem.Allocator` and `!void` return type for `core` module.
- [x] Ensure `math` module is stateless and does not require an `init` function or allocator.
- [ ] Implement `init` and `deinit` functions with `allocator: std.mem.Allocator` and `!void` return type for `platform` module.

# Core Module

- [ ] Define `Core` struct to hold engine-wide allocator.
- [ ] Implement `Core.init(allocator: std.mem.Allocator) !Core`.
- [ ] Implement `Core.deinit(core: *Core) void`.

# Math Module

- [ ] Add basic math types (e.g., `Vec2`, `Vec3`, `Mat4`).
- [ ] Implement common math operations (e.g., `add`, `sub`, `mul`, `dot`, `cross`).

# Platform Module

- [ ] Initialize SDL2 (or equivalent) in `platform.init`.
- [ ] Create a `Window` struct and implement `Window.init` and `Window.deinit`.
- [ ] Implement `platform.poll_events` to handle input.

# Renderer Module

- [ ] Create `renderer` module and link in `build.zig`.
- [ ] Define `Renderer` struct.
- [ ] Implement `Renderer.init` and `Renderer.deinit`.
- [ ] Implement basic rendering loop.

# ECS Module

- [ ] Create `ecs` module and link in `build.zig`.
- [ ] Define `ECS` struct.
- [ ] Implement `ECS.init` and `ECS.deinit`.
- [ ] Implement basic entity and component management.

# Main Loop

- [ ] Orchestrate module initialization and deinitialization in `main.zig`.
- [ ] Implement a basic game loop.
