#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/wait.h>

int main() {
    pid_t pid;
    int i;

    printf("Parent Process (PID: %d) creating 3 children...\n", getpid());

    for(i = 0; i < 3; i++) {
        pid = fork();

        if (pid < 0) {
            perror("Fork failed");
            exit(1);
        }
        else if (pid == 0) {
            // Child process
            printf("  [Child] PID %d started. Exiting immediately.\n", getpid());
            exit(0); // Child terminates, becomes a zombie if not waited for
        }
    }

    // Parent prevents zombies by waiting
    int status;
    pid_t wpid;

    printf("Parent waiting for children to terminate...\n");

    while ((wpid = wait(&status)) > 0) {
        printf("  [Parent] Cleaned up Child PID: %d\n", wpid);
    }

    printf("All children cleaned up. No zombies remaining.\n");
    return 0;
}
