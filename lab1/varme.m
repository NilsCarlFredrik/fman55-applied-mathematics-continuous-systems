tidsteg = .002;
antaltid=60;
savef=f;        %g??rs f??r att spara betydelsen av f, akoeff, etc
saveakoeff=akoeff;
savebkoeff=bkoeff;
saveanoll=anoll;
%
tid = tidsteg*(0:antaltid);
index=1:(N/2-1);
const=pi^2/L^2;
antalterm = 127;
%antalterm=input('antal termer (h??gst 127)')
%anv??nd formeln fr??n Fouriers metod f??r l??sning av v??rmeledningsproblem:
takoeff = exp(-tid'*index.^2*const).*(ones(size(tid))'*akoeff);
tbkoeff = exp(-tid'*index.^2*const).*(ones(size(tid))'*bkoeff);
losn = zeros(size(tid,2),size(X,2));
for j=1:(antaltid+1)
   akoeff = takoeff(j,:);
   bkoeff = tbkoeff(j,:);
   figure(3)
   summera;
   losnj = summ;
   losn(j,:) = losnj;
end
f=savef;
akoeff=saveakoeff;
bkoeff=savebkoeff;
anoll=saveanoll;
for j=1:(antaltid+1)
   losnj = losn(j,:);
   plot(X,losnj)
   axis([0 L -1.1 1.1])
   pause
end

