// Groovy DSL definition for a build task
def buildTask = task('build') {
    description = 'Builds the project'
    group = 'build'
    
    inputs.dir('src')
    outputs.dir('build')
    
    doLast {
        println 'Compiling source files...'
        // Simulate compilation
        mkdir 'build'
        println 'Build completed successfully!'
    }
}

// Additional helper tasks
def cleanTask = task('clean') {
    description = 'Cleans the build directory'
    group = 'build'
    
    doLast {
        delete 'build'
        println 'Build directory cleaned!'
    }
}

def testTask = task('test', dependsOn: buildTask) {
    description = 'Runs tests after building'
    group = 'verification'
    
    doLast {
        println 'Running tests...'
        // Simulate test execution
        println 'Tests passed!'
    }
}

// Function to create tasks dynamically
def task(String name, Closure config) {
    def task = new Task(name)
    config.resolveStrategy = Closure.DELEGATE_FIRST
    config.delegate = task
    config.call()
    return task
}

class Task {
    String name
    String description
    String group
    List<String> dependencies = []
    Closure action
    
    Task(String name) {
        this.name = name
    }
    
    def dependsOn(String... deps) {
        dependencies.addAll(deps)
        return this
    }
    
    def inputs = [dir: { dir -> println "Input dir: $dir" }]
    def outputs = [dir: { dir -> println "Output dir: $dir" }]
    
    def doLast(Closure closure) {
        action = closure
    }
    
    def mkdir(path) {
        println "Creating directory: $path"
    }
    
    def delete(path) {
        println "Deleting: $path"
    }
    
    String toString() {
        return "Task: $name (Group: $group, Description: $description)"
    }
}