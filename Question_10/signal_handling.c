#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <signal.h>
#include <sys/types.h>

// Signal handler function
void handle_sig(int sig) {
    if (sig == SIGTERM) {
        printf("\n[Parent] Received SIGTERM (%d). Ignoring it and continuing...\n", sig);
    } else if (sig == SIGINT) {
        printf("\n[Parent] Received SIGINT (%d). Exiting gracefully.\n", sig);
        exit(0);
    }
}

int main() {
    pid_t pid1, pid2;
    pid_t parent_pid = getpid();

    // Register signal handlers
    signal(SIGTERM, handle_sig);
    signal(SIGINT, handle_sig);

    printf("Parent (PID: %d) running indefinitely...\n", parent_pid);

    // Create Child 1 (Sends SIGTERM after 5s)
    if ((pid1 = fork()) == 0) {
        sleep(5);
        printf("  [Child 1] Sending SIGTERM to parent...\n");
        kill(parent_pid, SIGTERM);
        exit(0);
    }

    // Create Child 2 (Sends SIGINT after 10s)
    if ((pid2 = fork()) == 0) {
        sleep(10);
        printf("  [Child 2] Sending SIGINT to parent...\n");
        kill(parent_pid, SIGINT);
        exit(0);
    }

    // Parent loop
    while(1) {
        pause(); // Wait for signals
    }

    return 0;
}
