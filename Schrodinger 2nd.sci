clc;
clear;
close;
hbarc = 1973;          // hbar*c in eV Angstrom
mcsq  = 0.511e6;       // m*c^2 in eV
e     = 3.795;         // (eV Angstrom)^(1/2)
rmin = 0.001;          // Angstrom
rmax = 20;             // Angstrom
N    = 800;
dr = (rmax-rmin)/N;
K = (hbarc^2)/(2*mcsq*dr^2);
avec = [3 5 7];
for aa = 1:length(avec)

    a = avec(aa);

    
    r = zeros(N-1,1);

    for i = 1:N-1
        r(i) = rmin + i*dr;
    end

 
    T = zeros(N-1,N-1);

    for i = 1:N-1
        T(i,i) = 2*K;

        if i < N-1 then
            T(i,i+1) = -K;
            T(i+1,i) = -K;
        end
    end

    
    V = zeros(N-1,1);

    for i = 1:N-1
        V(i) = -(e^2/r(i))*exp(-r(i)/a);
    end

    Vmat = diag(V);

    H = T + Vmat;

  
    [U,D] = spec(H);

    energy = diag(D);

 
    [E0,index] = min(energy);

    
    u = U(:,index);

   
    u = u / sqrt(sum(u.^2)*dr);

   
    R = u ./ r;

    
    if R(1) < 0 then
        R = -R;
        u = -u;
    end

    
    mprintf("\n====================================\n");
    mprintf("Screening length a = %g Angstrom\n",a);
    mprintf("Ground state energy = %.6f eV\n",E0);
    mprintf("Ground state energy (3 s.f.) = %.3f eV\n",E0);
    mprintf("====================================\n");

   
    scf(aa);
    subplot(2,1,1);
    plot(r,V);
    xlabel("r (Angstrom)");
    ylabel("V(r) (eV)");
    title("Screened Coulomb Potential, a = "+string(a)+" Angstrom");

    
    subplot(2,1,2);
    plot(r,R);
    xlabel("r (Angstrom)");
    ylabel("R(r)");
    title("Ground State Wavefunction, a = "+string(a)+" Angstrom");

end
