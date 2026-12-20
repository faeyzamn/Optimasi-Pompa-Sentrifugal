
function P = powerPump(x,p)

    Q = x(1);
    N = x(2);

    Hs = p.Hstat + p.K*Q^2;

    etaP = p.etaMax - p.c*(Q/((N/p.N0)*p.QBEP)-1)^2;

    if etaP <= 0
        P = 1e12;
    else
        P = p.rho*p.g*Q*Hs/(etaP*p.etaMotor*p.etaVFD);
    end

end
