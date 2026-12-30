# MISSION gimbal command from the guidance node to the gimbal executor.
# While the gimbal is in MISSION the executor applies the command when it is valid and
# fresh (its stamp not older than its command timeout); with the command invalid, stale or
# absent it runs its own line-of-sight law. The executor keeps its own limits, window gate
# and protection.
std_msgs/Header header

# false: the executor ignores this message and runs its own MISSION law
bool valid

# The camera's angular rate about the camera FLU axes, in the world and on top of the
# executor's own stabilisation against the body's rotation [rad/s]:
# x roll right, y pitch down, z yaw left. A single-axis gimbal actuates pitch only.
# While the command is valid it is the whole law: on a gimbal with a roll or a yaw
# axis a rate left at 0 is a commanded 0 (no roll levelling, no yaw tracking).
geometry_msgs/Vector3 rate
