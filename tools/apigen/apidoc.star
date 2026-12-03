pb = proto.package("stardoc_output")

def module_net_listener():
    fn = pb.StarlarkFunctionInfo(
        function_name = "net.Listener",
        doc_string = "Wraps https://pkg.go.dev/net#Listener",
        parameter = [
            pb.FunctionParamInfo(
                name = "network",
                doc_string = 'The network must be "tcp", "tcp4", "tcp6", "unix" or "unixpacket".',
                default_value = "tcp",
                mandatory = False,
            ),
            pb.FunctionParamInfo(
                name = "address",
                doc_string = "The address must be of a compatible type for the network being dialed.",
                default_value = "localhost:0",
                mandatory = False,
            ),
        ],
        returns = pb.FunctionReturnInfo(
            doc_string = "a net.Listener instance",
        ),
    )
    return fn

def module_net():
    return pb.ModuleInfo(
        module_docstring = """
The net module provides support over the https://pkg.go.dev/net package.
        """,
        func_info = [
            module_net_listener(),
        ],
    )

def api():
    return pb.ApiInfo(
        api_docstring = """
The grpc-starlark API is as follows:
The global symbols include:

- the starlark builtins as described in https://github.com/google/starlark-go/blob/master/doc/spec.md#built-in-constants-and-functions
- a set of custom modules, described here.
        """,
        module_info = [
            module_net(),
        ],
    )

def main(ctx):
    return [api()]
