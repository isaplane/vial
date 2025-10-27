#load "build_test_runner.jai";

build :: ()
{
    set_build_options_dc(.{do_output = false});
    set_working_directory(#filepath);

    w := compiler_create_workspace("target");

    options := get_build_options(w);
    options.output_type = .EXECUTABLE;
    options.output_path = "bin";
    options.output_executable_name = "target";
    set_build_options(options, w);

    compiler_begin_intercept(w);

    add_build_file("src/hello_sailor.jai", w);

    compiler_end_intercept(w);
}

#run build();

#import "Basic";
#import "Compiler";
