/* Project: c:\users\admin\documents\compteur1.rdp */
/* Diagram: C:\Users\Admin\Documents\sCounter.rdd */

#include "RTDS_MACRO.h"
#ifdef __cplusplus
extern "C" {
#endif

/* DEFINES FOR STATES */
#define RTDS_state_idle 1
#define RTDS_state_RTDS_Idle 2

/* DEFINES FOR SIGNALS AND TIMERS */
char * RTDS_get_message_name(char * name, int id);
#define RTDS_message_ask 1
#define RTDS_message_reset 2
#define RTDS_message_add 3
#define RTDS_message_subtract 4
#define RTDS_message_value 5

/* DEFINES FOR SEMAPHORES */

/* DEFINES FOR PROCESSES */
#define RTDS_process_pCounter 1
#define RTDS_process_RTDS_Env 2

/* PROCESS PROTOTYPES */
RTDS_TASK_ENTRY_POINT_PROTO(pCounter);
RTDS_TASK_ENTRY_POINT_PROTO(RTDS_Env);

#ifdef __cplusplus
}
#endif

