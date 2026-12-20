
function [cineq,ceq] = pumpConstraint(x,p)

    Q = x(1);
    N = x(2);

    Hp = p.H0*(N/p.N0)^2 - p.a*Q^2;

    Hs = p.Hstat + p.K*Q^2;

    etaP = p.etaMax - p.c*(Q/((N/p.N0)*p.QBEP)-1)^2;

    cineq = p.etaMin - etaP;

    ceq = Hp - Hs;

end
