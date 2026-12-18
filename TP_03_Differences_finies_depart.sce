// TP03 S4 -- squelette étudiant, à compléter. Scilab 6.x.
// Aucun résultat n'est fabriqué : les blocs incomplets échouent explicitement.
clear; clc;
function [x,U,rho]=poisson1d(N,f,alpha,beta)
    if size(N,"*")<>1 | ~isreal(N) | N<3 | N<>floor(N) | isnan(N) | isinf(N) then error("N doit etre un entier fini >=3"); end
    if size(alpha,"*")<>1 | ~isreal(alpha) | isnan(alpha) | isinf(alpha) then error("alpha doit etre reel fini"); end
    if size(beta,"*")<>1 | ~isreal(beta) | isnan(beta) | isinf(beta) then error("beta doit etre reel fini"); end
    h=1/N; x=(0:N)'*h; n=N-1;
        xi = x(2:N);
    F = f(xi);
    if or(size(F) <> [n,1]) | ~isreal(F) | or(isnan(F)) | or(isinf(F)) then
        error("f doit renvoyer un vecteur reel fini de taille N-1");
    end
    A = 2*eye(n,n) - diag(ones(n-1,1),1) - diag(ones(n-1,1),-1);
    b = h^2*F;
    b(1) = b(1) + alpha;
    b(n) = b(n) + beta;
    Uint = A\b;
    U = [alpha; Uint; beta];
    rho = norm((A*Uint - b)/h^2, %inf);
endfunction
function [x,U,r,histoire,dt]=chaleurFTCS(N,T,rcible,epsilon)
    if size(N,"*")<>1 | ~isreal(N) | N<3 | N<>floor(N) | isnan(N) | isinf(N) then error("N doit etre un entier >=3"); end
    if size(T,"*")<>1 | ~isreal(T) | T<=0 | isnan(T) | isinf(T) then error("T doit etre fini et strictement positif"); end
    if size(rcible,"*")<>1 | ~isreal(rcible) | rcible<=0 | isnan(rcible) | isinf(rcible) then error("rcible doit etre fini et strictement positif"); end
    Unouveau = zeros(N+1,1);
        Unouveau(2:N) = U(2:N) + r*(U(1:N-1) - 2*U(2:N) + U(3:N+1));
        U = Unouveau;
        histoire(j+1,:) = [j*dt, norm(U,%inf)];
    U=sin(%pi*x)+epsilon*sin((N-1)*%pi*x); U(1)=0; U($)=0;
    histoire=zeros(m+1,2); histoire(1,:)=[0,norm(U,%inf)];
    for j=1:m
        // TODO 2 : mise à jour simultanée des N-1 valeurs intérieures.
        error("TODO chaleurFTCS : compléter la mise à jour");
        // histoire(j+1,:)=[j*dt,norm(U,%inf)];
    end
endfunction
// Les fonctions completes du CM sont dans CM03_fonctions_Scilab.sci.
// Les charger dans une session distincte pour comparer a votre propre code.
// Ne pas remplacer les sorties par les valeurs de reference.
// Transfert Q2 : u=1+2*x+sin(2*%pi*x), determiner source et bords.
if size(N,"*")<>1 | ~isreal(N) | N<3 | N<>floor(N) | isnan(N) | isinf(N) then error("N doit etre un entier >=3"); end
    if size(T,"*")<>1 | ~isreal(T) | T<=0 | isnan(T) | isinf(T) then error("T doit etre fini et positif"); end
    if size(nucible,"*")<>1 | ~isreal(nucible) | nucible<=0 | isnan(nucible) | isinf(nucible) then error("nucible doit etre fini et positif"); end
    h=1/N; x=(0:N)'*h;
    m=ceil(T/(nucible*h)); dt=T/m; nu=dt/h;
    G=g(x);
    if or(size(G)<>[N+1,1]) | ~isreal(G) | or(isnan(G)) | or(isinf(G)) then error("g invalide"); end
    if abs(G(1))>1d-10 | abs(G($))>1d-10 then error("donnee initiale incompatible avec les bords"); end
    W=zeros(N+1,m+1);
    W(2:N,1)=G(2:N);
    W(2:N,2)=W(2:N,1)+0.5*nu^2*(W(1:N-1,1)-2*W(2:N,1)+W(3:N+1,1));
    for j=2:m
        W(2:N,j+1)=2*W(2:N,j)-W(2:N,j-1)+nu^2*(W(1:N-1,j)-2*W(2:N,j)+W(3:N+1,j));
    end
    H=zeros(m+1,2);
    for j=1:m+1
        H(j,:)=[(j-1)*dt, norm(W(:,j),%inf)];
    end
    U=W(:,$);

function [x,U,nu,H,dt,W]=ondes1d(N,T,nucible,g)
    // Q11-Q14 : c=1, vitesse initiale nulle, bords fixes.
    // TODO : valider N,T,nucible et g, calculer h,m,dt,nu.
    // TODO : initialiser W(:,1), H(1,:) et le premier pas avec 1/2.
    // TODO : avancer en conservant deux niveaux anciens distincts.
    // TODO : imposer les bords et enregistrer tous les temps.
    error("TODO ondes1d : initialisation et recurrence centree");
endfunction
