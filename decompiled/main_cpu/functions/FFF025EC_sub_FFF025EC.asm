; ============================================================================
; Function: sub_FFF025EC
; Address:  0xFFF025EC - 0xFFF02753 (size=359 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF365BC (sub_FFF365A3) [Code_Near_Call]
; ============================================================================

sub_FFF025EC:
  ; XREF IN: 0xFFF365BC(Code_Near_Call)
  FFF025EC  6E25              pushm   r2-r5
  FFF025EE  7FB8              clrpsw  i
loc_FFF025F0:
  ; XREF IN: 0xFFF025F5(Code_Near_Jump)
  FFF025F0  FD6A05            mvfc    psw, r5
  FFF025F3  7D05              btst    #10h, r5
  FFF025F5  21FB              bne.b   loc_FFF025F0  ; XREF OUT: 0xFFF025F0:loc_FFF025F0
  FFF025F7  FB4E30C008        mov.l   #byte_8C030, r4  ; XREF OUT: 0x0008C030:byte_8C030
  FFF025FC  5842              movu.b  [r4], r2
  FFF025FE  7C71              btst    #7, r1
  FFF02600  FDE122            bmgeu   #1, r2
  FFF02603  7A02              bclr    #0, r2
  FFF02605  C342              mov.b   r2, [r4]
  FFF02607  6C11              shll    #1, r1
  FFF02609  7802              bset    #0, r2
  FFF0260B  03                nop
  FFF0260C  03                nop
  FFF0260D  03                nop
  FFF0260E  03                nop
  FFF0260F  03                nop
  FFF02610  03                nop
  FFF02611  03                nop
  FFF02612  03                nop
  FFF02613  03                nop
  FFF02614  03                nop
  FFF02615  03                nop
  FFF02616  03                nop
  FFF02617  03                nop
  FFF02618  03                nop
  FFF02619  C342              mov.b   r2, [r4]
  FFF0261B  03                nop
  FFF0261C  03                nop
  FFF0261D  03                nop
  FFF0261E  03                nop
  FFF0261F  03                nop
  FFF02620  03                nop
  FFF02621  03                nop
  FFF02622  03                nop
  FFF02623  03                nop
  FFF02624  03                nop
  FFF02625  03                nop
  FFF02626  03                nop
  FFF02627  03                nop
  FFF02628  7C71              btst    #7, r1
  FFF0262A  FDE122            bmgeu   #1, r2
  FFF0262D  7A02              bclr    #0, r2
  FFF0262F  C342              mov.b   r2, [r4]
  FFF02631  6C11              shll    #1, r1
  FFF02633  7802              bset    #0, r2
  FFF02635  03                nop
  FFF02636  03                nop
  FFF02637  03                nop
  FFF02638  03                nop
  FFF02639  03                nop
  FFF0263A  03                nop
  FFF0263B  03                nop
  FFF0263C  03                nop
  FFF0263D  03                nop
  FFF0263E  03                nop
  FFF0263F  03                nop
  FFF02640  03                nop
  FFF02641  03                nop
  FFF02642  03                nop
  FFF02643  C342              mov.b   r2, [r4]
  FFF02645  03                nop
  FFF02646  03                nop
  FFF02647  03                nop
  FFF02648  03                nop
  FFF02649  03                nop
  FFF0264A  03                nop
  FFF0264B  03                nop
  FFF0264C  03                nop
  FFF0264D  03                nop
  FFF0264E  03                nop
  FFF0264F  03                nop
  FFF02650  03                nop
  FFF02651  03                nop
  FFF02652  7C71              btst    #7, r1
  FFF02654  FDE122            bmgeu   #1, r2
  FFF02657  7A02              bclr    #0, r2
  FFF02659  C342              mov.b   r2, [r4]
  FFF0265B  6C11              shll    #1, r1
  FFF0265D  7802              bset    #0, r2
  FFF0265F  03                nop
  FFF02660  03                nop
  FFF02661  03                nop
  FFF02662  03                nop
  FFF02663  03                nop
  FFF02664  03                nop
  FFF02665  03                nop
  FFF02666  03                nop
  FFF02667  03                nop
  FFF02668  03                nop
  FFF02669  03                nop
  FFF0266A  03                nop
  FFF0266B  03                nop
  FFF0266C  03                nop
  FFF0266D  C342              mov.b   r2, [r4]
  FFF0266F  03                nop
  FFF02670  03                nop
  FFF02671  03                nop
  FFF02672  03                nop
  FFF02673  03                nop
  FFF02674  03                nop
  FFF02675  03                nop
  FFF02676  03                nop
  FFF02677  03                nop
  FFF02678  03                nop
  FFF02679  03                nop
  FFF0267A  03                nop
  FFF0267B  03                nop
  FFF0267C  7C71              btst    #7, r1
  FFF0267E  FDE122            bmgeu   #1, r2
  FFF02681  7A02              bclr    #0, r2
  FFF02683  C342              mov.b   r2, [r4]
  FFF02685  6C11              shll    #1, r1
  FFF02687  7802              bset    #0, r2
  FFF02689  03                nop
  FFF0268A  03                nop
  FFF0268B  03                nop
  FFF0268C  03                nop
  FFF0268D  03                nop
  FFF0268E  03                nop
  FFF0268F  03                nop
  FFF02690  03                nop
  FFF02691  03                nop
  FFF02692  03                nop
  FFF02693  03                nop
  FFF02694  03                nop
  FFF02695  03                nop
  FFF02696  03                nop
  FFF02697  C342              mov.b   r2, [r4]
  FFF02699  03                nop
  FFF0269A  03                nop
  FFF0269B  03                nop
  FFF0269C  03                nop
  FFF0269D  03                nop
  FFF0269E  03                nop
  FFF0269F  03                nop
  FFF026A0  03                nop
  FFF026A1  03                nop
  FFF026A2  03                nop
  FFF026A3  03                nop
  FFF026A4  03                nop
  FFF026A5  03                nop
  FFF026A6  7C71              btst    #7, r1
  FFF026A8  FDE122            bmgeu   #1, r2
  FFF026AB  7A02              bclr    #0, r2
  FFF026AD  C342              mov.b   r2, [r4]
  FFF026AF  6C11              shll    #1, r1
  FFF026B1  7802              bset    #0, r2
  FFF026B3  03                nop
  FFF026B4  03                nop
  FFF026B5  03                nop
  FFF026B6  03                nop
  FFF026B7  03                nop
  FFF026B8  03                nop
  FFF026B9  03                nop
  FFF026BA  03                nop
  FFF026BB  03                nop
  FFF026BC  03                nop
  FFF026BD  03                nop
  FFF026BE  03                nop
  FFF026BF  03                nop
  FFF026C0  03                nop
  FFF026C1  C342              mov.b   r2, [r4]
  FFF026C3  03                nop
  FFF026C4  03                nop
  FFF026C5  03                nop
  FFF026C6  03                nop
  FFF026C7  03                nop
  FFF026C8  03                nop
  FFF026C9  03                nop
  FFF026CA  03                nop
  FFF026CB  03                nop
  FFF026CC  03                nop
  FFF026CD  03                nop
  FFF026CE  03                nop
  FFF026CF  03                nop
  FFF026D0  7C71              btst    #7, r1
  FFF026D2  FDE122            bmgeu   #1, r2
  FFF026D5  7A02              bclr    #0, r2
  FFF026D7  C342              mov.b   r2, [r4]
  FFF026D9  6C11              shll    #1, r1
  FFF026DB  7802              bset    #0, r2
  FFF026DD  03                nop
  FFF026DE  03                nop
  FFF026DF  03                nop
  FFF026E0  03                nop
  FFF026E1  03                nop
  FFF026E2  03                nop
  FFF026E3  03                nop
  FFF026E4  03                nop
  FFF026E5  03                nop
  FFF026E6  03                nop
  FFF026E7  03                nop
  FFF026E8  03                nop
  FFF026E9  03                nop
  FFF026EA  03                nop
  FFF026EB  C342              mov.b   r2, [r4]
  FFF026ED  03                nop
  FFF026EE  03                nop
  FFF026EF  03                nop
  FFF026F0  03                nop
  FFF026F1  03                nop
  FFF026F2  03                nop
  FFF026F3  03                nop
  FFF026F4  03                nop
  FFF026F5  03                nop
  FFF026F6  03                nop
  FFF026F7  03                nop
  FFF026F8  03                nop
  FFF026F9  03                nop
  FFF026FA  7C71              btst    #7, r1
  FFF026FC  FDE122            bmgeu   #1, r2
  FFF026FF  7A02              bclr    #0, r2
  FFF02701  C342              mov.b   r2, [r4]
  FFF02703  6C11              shll    #1, r1
  FFF02705  7802              bset    #0, r2
  FFF02707  03                nop
  FFF02708  03                nop
  FFF02709  03                nop
  FFF0270A  03                nop
  FFF0270B  03                nop
  FFF0270C  03                nop
  FFF0270D  03                nop
  FFF0270E  03                nop
  FFF0270F  03                nop
  FFF02710  03                nop
  FFF02711  03                nop
  FFF02712  03                nop
  FFF02713  03                nop
  FFF02714  03                nop
  FFF02715  C342              mov.b   r2, [r4]
  FFF02717  03                nop
  FFF02718  03                nop
  FFF02719  03                nop
  FFF0271A  03                nop
  FFF0271B  03                nop
  FFF0271C  03                nop
  FFF0271D  03                nop
  FFF0271E  03                nop
  FFF0271F  03                nop
  FFF02720  03                nop
  FFF02721  03                nop
  FFF02722  03                nop
  FFF02723  03                nop
  FFF02724  7C71              btst    #7, r1
  FFF02726  FDE122            bmgeu   #1, r2
  FFF02729  7A02              bclr    #0, r2
  FFF0272B  C342              mov.b   r2, [r4]
  FFF0272D  6C11              shll    #1, r1
  FFF0272F  7802              bset    #0, r2
  FFF02731  03                nop
  FFF02732  03                nop
  FFF02733  03                nop
  FFF02734  03                nop
  FFF02735  03                nop
  FFF02736  03                nop
  FFF02737  03                nop
  FFF02738  03                nop
  FFF02739  03                nop
  FFF0273A  03                nop
  FFF0273B  03                nop
  FFF0273C  03                nop
  FFF0273D  03                nop
  FFF0273E  03                nop
  FFF0273F  C342              mov.b   r2, [r4]
  FFF02741  03                nop
  FFF02742  03                nop
  FFF02743  03                nop
  FFF02744  03                nop
  FFF02745  03                nop
  FFF02746  03                nop
  FFF02747  03                nop
  FFF02748  03                nop
  FFF02749  03                nop
  FFF0274A  03                nop
  FFF0274B  03                nop
  FFF0274C  03                nop
  FFF0274D  03                nop
  FFF0274E  7FA8              setpsw  i
  FFF02750  6F25              popm    r2-r5
  FFF02752  02                rts
