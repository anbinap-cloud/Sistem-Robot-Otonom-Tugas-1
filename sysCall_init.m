function sysCall_init()
    leftMotor = sim.getObjectHandle("Pioneer_p3dx_leftMotor")
    rightMotor = sim.getObjectHandle("Pioneer_p3dx_rightMotor")
    robot = sim.getObjectHandle("Pioneer_p3dx")

    timeData = {}
    phiL = {}
    phiR = {}
    Vx = {}
    omega = {}
end

function sysCall_actuation()
    t = sim.getSimulationTime()

    -- ambil kecepatan roda
    vL = sim.getJointVelocity(leftMotor)
    vR = sim.getJointVelocity(rightMotor)

    -- ambil velocity robot
    linearVel, angularVel = sim.getObjectVelocity(robot)

    -- simpan data
    table.insert(timeData, t)
    table.insert(phiL, vL)
    table.insert(phiR, vR)
    table.insert(Vx, linearVel[1])   -- arah x
    table.insert(omega, angularVel[3]) -- rotasi z
end

function sysCall_cleanup()
    for i=1,#timeData do
        print(timeData[i], phiL[i], phiR[i], Vx[i], omega[i])
    end
end
