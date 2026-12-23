; ============================================================================
; Function: sub_133B3
; Address:  0x000133B3 - 0x0001384F (size=1180 bytes, chunks=1)
; Callers (2):
;   <- 0x000138A7 (sub_1384F) [Code_Near_Call]
;   <- 0x000138C8 (sub_1384F) [Code_Near_Call]
; Callees (33):
;   -> 0x000164AF (sub_164AF) [Code_Near_Call]
;   -> 0x0001619A (sub_1619A) [Code_Near_Call]
;   -> 0x00012548 (sub_12548) [Code_Near_Call]
;   -> 0x00013355 (sub_13355) [Code_Near_Call]
;   -> 0x00016BD0 (sub_16BD0) [Code_Near_Call]
;   -> 0x00016BDE (sub_16BDE) [Code_Near_Call]
;   -> 0x0001336D (sub_1336D) [Code_Near_Call]
;   -> 0x00014AD4 (sub_14AD4) [Code_Near_Call]
;   -> 0x00014AE7 (sub_14AE7) [Code_Near_Call]
;   -> 0x00013392 (sub_13392) [Code_Near_Call]
;   -> 0x00015A00 (sub_15A00) [Code_Near_Call]
;   -> 0x00015A36 (sub_15A36) [Code_Near_Call]
;   -> 0x00011F27 (sub_11F27) [Code_Near_Call]
;   -> 0x000145EF (sub_145EF) [Code_Near_Call]
;   -> 0x00012517 (sub_12517) [Code_Near_Call]
;   -> 0x0001339B (sub_1339B) [Code_Near_Call]
;   -> 0x00012618 (sub_12618) [Code_Near_Call]
;   -> 0x00014E72 (sub_14E72) [Code_Near_Call]
;   -> 0x00012460 (sub_12460) [Code_Near_Call]
;   -> 0x0001463B (sub_1463B) [Code_Near_Call]
;   -> 0x0001226F (sub_1226F) [Code_Near_Call]
;   -> 0x0001228B (sub_1228B) [Code_Near_Call]
;   -> 0x00012256 (sub_12256) [Code_Near_Call]
;   -> 0x000122C5 (sub_122C5) [Code_Near_Call]
;   -> 0x00011E9A (sub_11E9A) [Code_Near_Call]
;   -> 0x000156AE (sub_156AE) [Code_Near_Call]
;   -> 0x00015752 (sub_15752) [Code_Near_Call]
;   -> 0x00011F35 (sub_11F35) [Code_Near_Call]
;   -> 0x00015705 (sub_15705) [Code_Near_Call]
;   -> 0x000120A8 (sub_120A8) [Code_Near_Call]
;   -> 0x00012151 (sub_12151) [Code_Near_Call]
;   -> 0x0001209C (sub_1209C) [Code_Near_Call]
;   -> 0x00011F2E (sub_11F2E) [Code_Near_Call]
; ============================================================================

sub_133B3:
  ; XREF IN: 0x000138A7(Code_Near_Call), 0x000138C8(Code_Near_Call)
  000133B3  50D5              pshboth XAR5
  000133B5  20                nop
  000133B6  20                nop
  000133B7  A93100456D        mov     *(#word_8ADA), AR1  ; XREF OUT: 0x00008ADA:word_8ADA
  000133BC  EC31DE003F02      amar    *(#word_7E04), XAR5  ; XREF OUT: 0x00007E04:word_7E04
  000133C2  7DFFFF19          and     #0FFFFh, AR1, AC1
  000133C6  90D0              mov     XAR5, AC0
  000133C8  2410              add     AC1, AC0
  000133CA  900B              mov     AC0, XAR3
  000133CC  D8AD990062        sub     AR1, *AR5(#62h), AR1
  000133D1  1462B4            aadd    #62h, AR3
  000133D4  7B000149          add     #1, AR1, T0
  000133D8  90B0              mov     XAR3, AC0
  000133DA  9008              mov     AC0, XAR0
  000133DC  6C0164AF          call    sub_164AF  ; XREF OUT: 0x000164AF:sub_164AF
  000133E0  D6319400456D      add     *(#word_8ADA), T0, AR1  ; XREF OUT: 0x00008ADA:word_8ADA
  000133E6  ECA18E            amar    *AR5, XAR0
  000133E9  AA0D0062          mov     *AR0(#62h), AR2
  000133ED  12A894            cmpu    AR2 >= AR1, TC1
  000133F0  21                || nop
  000133F1  6D640451          bcc     loc_13846, TC1  ; XREF OUT: 0x00013846:loc_13846
  000133F5  E6310000456D      mov     #0, *(#word_8ADA)  ; XREF OUT: 0x00008ADA:word_8ADA
  000133FB  EC01BE            amar    *AR0, XAR3
  000133FE  9080              mov     XAR0, AC0
  00013400  1462B4            aadd    #62h, AR3
  00013403  DF6115            mov     uns(*AR3), AC1
  00013406  2410              add     AC1, AC0
  00013408  900A              mov     AC0, XAR2
  0001340A  F04D00FF0062      cmp     *AR2(#62h) == #255, TC1
  00013410  6D74042A          bcc     loc_1383E, !TC1  ; XREF OUT: 0x0001383E:loc_1383E
  00013414  A061              mov     *AR3, AC0
  00013416  100708            sftl    AC0, #8
  00013419  DA0D900063        or      *AR0(#63h), AC0, AR1
  0001341E  2294              mov     AR1, T0
  00013420  AA3100456F        mov     *(#word_8ADE), AR2  ; XREF OUT: 0x00008ADE:word_8ADE
  00013425  041A21            bcc     loc_13449, AR2 != #0  ; XREF OUT: 0x00013449:loc_13449
  00013428  76030098          mov     #300h, AR1
  0001342C  124C94            cmpu    T0 != AR1, TC1
  0001342F  21                || nop
  00013430  6D640417          bcc     loc_1384B, TC1  ; XREF OUT: 0x0001384B:loc_1384B
  00013434  DC0D00066E        btst    #0, *AR0(#66Eh), TC1
  00013439  6264              bcc     loc_1343F, TC1  ; XREF OUT: 0x0001343F:loc_1343F
  0001343B  6C01619A          call    sub_1619A  ; XREF OUT: 0x0001619A:sub_1619A
loc_1343F:
  ; XREF IN: 0x00013439(Code_Near_Jump)
  0001343F  F5310001004570    or      #1, *(#word_8AE0)  ; XREF OUT: 0x00008AE0:word_8AE0
  00013446  060402            b       loc_1384B  ; XREF OUT: 0x0001384B:loc_1384B
loc_13449:
  ; XREF IN: 0x00013425(Code_Near_Jump)
  00013449  760440A8          mov     #440h, AR2
  0001344D  12A440            cmp     AR2 < T0, TC1
  00013450  21                || nop
  00013451  046475            bcc     loc_134C9, TC1  ; XREF OUT: 0x000134C9:loc_134C9
  00013454  1240A0            cmp     T0 == AR2, TC1
  00013457  21                || nop
  00013458  6D64037F          bcc     loc_137DB, TC1  ; XREF OUT: 0x000137DB:loc_137DB
  0001345C  76040AA8          mov     #40Ah, AR2
  00013460  12A440            cmp     AR2 < T0, TC1
  00013463  21                || nop
  00013464  04643B            bcc     loc_134A2, TC1  ; XREF OUT: 0x000134A2:loc_134A2
  00013467  1240A0            cmp     T0 == AR2, TC1
  0001346A  21                || nop
  0001346B  6D640102          bcc     loc_13571, TC1  ; XREF OUT: 0x00013571:loc_13571
  0001346F  76A21098          mov     #-5DF0h, AR1
  00013473  124094            cmpu    T0 == AR1, TC1
  00013476  21                || nop
  00013477  6D640324          bcc     loc_1379F, TC1  ; XREF OUT: 0x0001379F:loc_1379F
  0001347B  76030098          mov     #300h, AR1
  0001347F  124094            cmpu    T0 == AR1, TC1
  00013482  21                || nop
  00013483  6D640302          bcc     loc_13789, TC1  ; XREF OUT: 0x00013789:loc_13789
  00013487  76030598          mov     #305h, AR1
  0001348B  124094            cmpu    T0 == AR1, TC1
  0001348E  21                || nop
  0001348F  6D6403A0          bcc     loc_13833, TC1  ; XREF OUT: 0x00013833:loc_13833
  00013493  76040198          mov     #401h, AR1
  00013497  124094            cmpu    T0 == AR1, TC1
  0001349A  21                || nop
  0001349B  6D6400EC          bcc     loc_1358B, TC1  ; XREF OUT: 0x0001358B:loc_1358B
  0001349F  0603A9            b       loc_1384B  ; XREF OUT: 0x0001384B:loc_1384B
loc_134A2:
  ; XREF IN: 0x00013464(Code_Near_Jump)
  000134A2  76041498          mov     #414h, AR1
  000134A6  124094            cmpu    T0 == AR1, TC1
  000134A9  21                || nop
  000134AA  6D640371          bcc     loc_1381F, TC1  ; XREF OUT: 0x0001381F:loc_1381F
  000134AE  76041598          mov     #415h, AR1
  000134B2  124094            cmpu    T0 == AR1, TC1
  000134B5  21                || nop
  000134B6  6D640351          bcc     loc_1380B, TC1  ; XREF OUT: 0x0001380B:loc_1380B
  000134BA  76041698          mov     #416h, AR1
  000134BE  124094            cmpu    T0 == AR1, TC1
  000134C1  21                || nop
  000134C2  6D640330          bcc     loc_137F6, TC1  ; XREF OUT: 0x000137F6:loc_137F6
  000134C6  060382            b       loc_1384B  ; XREF OUT: 0x0001384B:loc_1384B
loc_134C9:
  ; XREF IN: 0x00013451(Code_Near_Jump)
  000134C9  760C3198          mov     #0C31h, AR1
  000134CD  129440            cmp     AR1 < T0, TC1
  000134D0  21                || nop
  000134D1  04642D            bcc     loc_13501, TC1  ; XREF OUT: 0x00013501:loc_13501
  000134D4  124090            cmp     T0 == AR1, TC1
  000134D7  21                || nop
  000134D8  6D6402EB          bcc     loc_137C7, TC1  ; XREF OUT: 0x000137C7:loc_137C7
  000134DC  7604C198          mov     #4C1h, AR1
  000134E0  124094            cmpu    T0 == AR1, TC1
  000134E3  21                || nop
  000134E4  046457            bcc     loc_1353E, TC1  ; XREF OUT: 0x0001353E:loc_1353E
  000134E7  76080798          mov     #807h, AR1
  000134EB  124094            cmpu    T0 == AR1, TC1
  000134EE  21                || nop
  000134EF  6D6402DE          bcc     loc_137D1, TC1  ; XREF OUT: 0x000137D1:loc_137D1
  000134F3  76081298          mov     #812h, AR1
  000134F7  124094            cmpu    T0 == AR1, TC1
  000134FA  21                || nop
  000134FB  04642A            bcc     loc_13528, TC1  ; XREF OUT: 0x00013528:loc_13528
  000134FE  06034A            b       loc_1384B  ; XREF OUT: 0x0001384B:loc_1384B
loc_13501:
  ; XREF IN: 0x000134D1(Code_Near_Jump)
  00013501  760E2298          mov     #0E22h, AR1
  00013505  124094            cmpu    T0 == AR1, TC1
  00013508  21                || nop
  00013509  6D6402B0          bcc     loc_137BD, TC1  ; XREF OUT: 0x000137BD:loc_137BD
  0001350D  76123098          mov     #1230h, AR1
  00013511  124094            cmpu    T0 == AR1, TC1
  00013514  21                || nop
  00013515  6D64029A          bcc     loc_137B3, TC1  ; XREF OUT: 0x000137B3:loc_137B3
  00013519  76290398          mov     #2903h, AR1
  0001351D  124094            cmpu    T0 == AR1, TC1
  00013520  21                || nop
  00013521  6D640284          bcc     loc_137A9, TC1  ; XREF OUT: 0x000137A9:loc_137A9
  00013525  060323            b       loc_1384B  ; XREF OUT: 0x0001384B:loc_1384B
loc_13528:
  ; XREF IN: 0x000134FB(Code_Near_Jump)
  00013528  A931004A24        mov     *(#word_9448), AR1  ; XREF OUT: 0x00009448:word_9448
  0001352D  6D09031A          bcc     loc_1384B, AR1 == #0  ; XREF OUT: 0x0001384B:loc_1384B
  00013531  146484            aadd    #64h, AR0
  00013534  6C012548          call    sub_12548  ; XREF OUT: 0x00012548:sub_12548
  00013538  08FE1A            call    sub_13355  ; XREF OUT: 0x00013355:sub_13355
  0001353B  06030D            b       loc_1384B  ; XREF OUT: 0x0001384B:loc_1384B
loc_1353E:
  ; XREF IN: 0x000134E4(Code_Near_Jump)
  0001353E  EC31AE005328      amar    *(#word_A650), XAR2  ; XREF OUT: 0x0000A650:word_A650
  00013544  EC31BE003F02      amar    *(#word_7E04), XAR3  ; XREF OUT: 0x00007E04:word_7E04
  0001354A  A941              mov     *AR2, AR1
  0001354C  AC6D0064          mov     *AR3(#64h), AR4
  00013550  12CC94            cmpu    AR4 != AR1, TC1
  00013553  21                || nop
  00013554  6D6402F3          bcc     loc_1384B, TC1  ; XREF OUT: 0x0001384B:loc_1384B
  00013558  A953              mov     *(AR2+T1), AR1
  0001355A  AA6D0065          mov     *AR3(#65h), AR2
  0001355E  12AC94            cmpu    AR2 != AR1, TC1
  00013561  21                || nop
  00013562  6D6402E5          bcc     loc_1384B, TC1  ; XREF OUT: 0x0001384B:loc_1384B
  00013566  ED3108007F80      mov     dbl(*(#dword_FF00)), AC0  ; XREF OUT: 0x0000FF00:dword_FF00
  0001356C  9200              call    AC0
  0001356E  0602DA            b       loc_1384B  ; XREF OUT: 0x0001384B:loc_1384B
loc_13571:
  ; XREF IN: 0x0001346B(Code_Near_Jump)
  00013571  6709              bcc     loc_13581, AR1 == #0  ; XREF OUT: 0x00013581:loc_13581
  00013573  76FFFFA8          mov     #-1, AR2
  00013577  1290A4            cmpu    AR1 == AR2, TC1
  0001357A  21                || nop
  0001357B  6264              bcc     loc_13581, TC1  ; XREF OUT: 0x00013581:loc_13581
  0001357D  6C016BD0          call    sub_16BD0  ; XREF OUT: 0x00016BD0:sub_16BD0
loc_13581:
  ; XREF IN: 0x00013571(Code_Near_Jump), 0x0001357B(Code_Near_Jump)
  00013581  6C016BDE          call    sub_16BDE  ; XREF OUT: 0x00016BDE:sub_16BDE
  00013585  08FDE5            call    sub_1336D  ; XREF OUT: 0x0001336D:sub_1336D
  00013588  0602C0            b       loc_1384B  ; XREF OUT: 0x0001384B:loc_1384B
loc_1358B:
  ; XREF IN: 0x0001349B(Code_Near_Jump)
  0001358B  A931003F67        mov     *(#word_7ECE), AR1  ; XREF OUT: 0x00007ECE:word_7ECE
  00013590  AA31004A1E        mov     *(#word_943C), AR2  ; XREF OUT: 0x0000943C:word_943C
  00013595  180199            and     #1, AR1, AR1
  00013598  12A094            cmpu    AR2 == AR1, TC1
  0001359B  21                || nop
  0001359C  046429            bcc     loc_135C8, TC1  ; XREF OUT: 0x000135C8:loc_135C8
  0001359F  C931004A1E        mov     AR1, *(#word_943C)  ; XREF OUT: 0x0000943C:word_943C
  000135A4  A931004A2C        mov     *(#word_9458), AR1  ; XREF OUT: 0x00009458:word_9458
  000135A9  04191C            bcc     loc_135C8, AR1 != #0  ; XREF OUT: 0x000135C8:loc_135C8
  000135AC  6C014AD4          call    sub_14AD4  ; XREF OUT: 0x00014AD4:sub_14AD4
  000135B0  6C014AE7          call    sub_14AE7  ; XREF OUT: 0x00014AE7:sub_14AE7
  000135B4  08FDDB            call    sub_13392  ; XREF OUT: 0x00013392:sub_13392
  000135B7  A931004A1E        mov     *(#word_943C), AR1  ; XREF OUT: 0x0000943C:word_943C
  000135BC  6319              bcc     loc_135C4, AR1 != #0  ; XREF OUT: 0x000135C4:loc_135C4
  000135BE  6C015A00          call    sub_15A00  ; XREF OUT: 0x00015A00:sub_15A00
  000135C2  4A04              b       loc_135C8  ; XREF OUT: 0x000135C8:loc_135C8
loc_135C4:
  ; XREF IN: 0x000135BC(Code_Near_Jump)
  000135C4  6C015A36          call    sub_15A36  ; XREF OUT: 0x00015A36:sub_15A36
loc_135C8:
  ; XREF IN: 0x0001359C(Code_Near_Jump), 0x000135A9(Code_Near_Jump), 0x000135C2(Code_Near_Jump)
  000135C8  A931003F66        mov     *(#word_7ECC), AR1  ; XREF OUT: 0x00007ECC:word_7ECC
  000135CD  180199            and     #1, AR1, AR1
  000135D0  AA31004A2D        mov     *(#word_945A), AR2  ; XREF OUT: 0x0000945A:word_945A
  000135D5  12A094            cmpu    AR2 == AR1, TC1
  000135D8  21                || nop
  000135D9  61E4              bcc     loc_135DE, TC1  ; XREF OUT: 0x000135DE:loc_135DE
  000135DB  08FDB4            call    sub_13392  ; XREF OUT: 0x00013392:sub_13392
loc_135DE:
  ; XREF IN: 0x000135D9(Code_Near_Jump)
  000135DE  C931004A2D        mov     AR1, *(#word_945A)  ; XREF OUT: 0x0000945A:word_945A
  000135E3  EC31DE003F66      amar    *(#word_7ECC), XAR5  ; XREF OUT: 0x00007ECC:word_7ECC
  000135E9  A0A1              mov     *AR5, AC0
  000135EB  76000240          bfxtr   #2, AC0, T0
  000135EF  AA31004A2B        mov     *(#word_9456), AR2  ; XREF OUT: 0x00009456:word_9456
  000135F4  76000290          bfxtr   #2, AC0, AR1
  000135F8  12A094            cmpu    AR2 == AR1, TC1
  000135FB  21                || nop
  000135FC  65E4              bcc     loc_13609, TC1  ; XREF OUT: 0x00013609:loc_13609
  000135FE  C931004A2B        mov     AR1, *(#word_9456)  ; XREF OUT: 0x00009456:word_9456
  00013603  6C011F27          call    sub_11F27  ; XREF OUT: 0x00011F27:sub_11F27
  00013607  A0A1              mov     *AR5, AC0
loc_13609:
  ; XREF IN: 0x000135FC(Code_Near_Jump)
  00013609  EC0408            btst    @2, AC0, TC1
  0001360C  04741A            bcc     loc_13629, !TC1  ; XREF OUT: 0x00013629:loc_13629
  0001360F  A931004A2C        mov     *(#word_9458), AR1  ; XREF OUT: 0x00009458:word_9458
  00013614  041912            bcc     loc_13629, AR1 != #0  ; XREF OUT: 0x00013629:loc_13629
  00013617  6C014AE7          call    sub_14AE7  ; XREF OUT: 0x00014AE7:sub_14AE7
  0001361B  A931004A1E        mov     *(#word_943C), AR1  ; XREF OUT: 0x0000943C:word_943C
  00013620  6389              bcc     loc_13629, AR1 == #0  ; XREF OUT: 0x00013629:loc_13629
  00013622  6C015A36          call    sub_15A36  ; XREF OUT: 0x00015A36:sub_15A36
  00013626  08FD69            call    sub_13392  ; XREF OUT: 0x00013392:sub_13392
loc_13629:
  ; XREF IN: 0x0001360C(Code_Near_Jump), 0x00013614(Code_Near_Jump), 0x00013620(Code_Near_Jump)
  00013629  DC3130003F66      btst    #3, *(#word_7ECC), TC1  ; XREF OUT: 0x00007ECC:word_7ECC
  0001362F  046414            bcc     loc_13646, TC1  ; XREF OUT: 0x00013646:loc_13646
  00013632  E63100004A2A      mov     #0, *(#word_9454)  ; XREF OUT: 0x00009454:word_9454
  00013638  A931004A29        mov     *(#word_9452), AR1  ; XREF OUT: 0x00009452:word_9452
  0001363D  040912            bcc     loc_13652, AR1 == #0  ; XREF OUT: 0x00013652:loc_13652
  00013640  6C0145EF          call    sub_145EF  ; XREF OUT: 0x000145EF:sub_145EF
  00013644  4A0C              b       loc_13652  ; XREF OUT: 0x00013652:loc_13652
loc_13646:
  ; XREF IN: 0x0001362F(Code_Near_Jump)
  00013646  E63101004A2A      mov     #1, *(#word_9454)  ; XREF OUT: 0x00009454:word_9454
  0001364C  E63101004A29      mov     #1, *(#word_9452)  ; XREF OUT: 0x00009452:word_9452
loc_13652:
  ; XREF IN: 0x0001363D(Code_Near_Jump), 0x00013644(Code_Near_Jump)
  00013652  EC31BE003F02      amar    *(#word_7E04), XAR3  ; XREF OUT: 0x00007E04:word_7E04
  00013658  A06D0064          mov     *AR3(#64h), AC0
  0001365C  76001090          bfxtr   #10h, AC0, AR1
  00013660  C931004A28        mov     AR1, *(#word_9450)  ; XREF OUT: 0x00009450:word_9450
  00013665  76002090          bfxtr   #20h, AC0, AR1 ; ' '
  00013669  C931004A27        mov     AR1, *(#word_944E)  ; XREF OUT: 0x0000944E:word_944E
  0001366E  76004090          bfxtr   #40h, AC0, AR1 ; '@'
  00013672  C931004A26        mov     AR1, *(#word_944C)  ; XREF OUT: 0x0000944C:word_944C
  00013677  A06D0065          mov     *AR3(#65h), AC0
  0001367B  76008090          bfxtr   #80h, AC0, AR1
  0001367F  C931004A25        mov     AR1, *(#word_944A)  ; XREF OUT: 0x0000944A:word_944A
  00013684  76004090          bfxtr   #40h, AC0, AR1 ; '@'
  00013688  AA31004A24        mov     *(#word_9448), AR2  ; XREF OUT: 0x00009448:word_9448
  0001368D  12A094            cmpu    AR2 == AR1, TC1
  00013690  21                || nop
  00013691  04642E            bcc     loc_136C2, TC1  ; XREF OUT: 0x000136C2:loc_136C2
  00013694  C931004A24        mov     AR1, *(#word_9448)  ; XREF OUT: 0x00009448:word_9448
  00013699  041918            bcc     loc_136B4, AR1 != #0  ; XREF OUT: 0x000136B4:loc_136B4
  0001369C  6C012517          call    sub_12517  ; XREF OUT: 0x00012517:sub_12517
  000136A0  E63101004A1D      mov     #1, *(#word_943A)  ; XREF OUT: 0x0000943A:word_943A
  000136A6  DC3160003F02      btst    #6, *(#word_7E04), TC1  ; XREF OUT: 0x00007E04:word_7E04
  000136AC  047413            bcc     loc_136C2, !TC1  ; XREF OUT: 0x000136C2:loc_136C2
  000136AF  08FCE9            call    sub_1339B  ; XREF OUT: 0x0001339B:sub_1339B
  000136B2  4A0E              b       loc_136C2  ; XREF OUT: 0x000136C2:loc_136C2
loc_136B4:
  ; XREF IN: 0x00013699(Code_Near_Jump)
  000136B4  E63100004A1D      mov     #0, *(#word_943A)  ; XREF OUT: 0x0000943A:word_943A
  000136BA  6C012618          call    sub_12618  ; XREF OUT: 0x00012618:sub_12618
  000136BE  6C014E72          call    sub_14E72  ; XREF OUT: 0x00014E72:sub_14E72
loc_136C2:
  ; XREF IN: 0x00013691(Code_Near_Jump), 0x000136AC(Code_Near_Jump), 0x000136B2(Code_Near_Jump)
  000136C2  EC31DE003F02      amar    *(#word_7E04), XAR5  ; XREF OUT: 0x00007E04:word_7E04
  000136C8  A0AD0065          mov     *AR5(#65h), AC0
  000136CC  76002090          bfxtr   #20h, AC0, AR1 ; ' '
  000136D0  C931004A23        mov     AR1, *(#word_9446)  ; XREF OUT: 0x00009446:word_9446
  000136D5  760010A0          bfxtr   #10h, AC0, AR2
  000136D9  CA31004A22        mov     AR2, *(#word_9444)  ; XREF OUT: 0x00009444:word_9444
  000136DE  AB31004A21        mov     *(#word_9442), AR3  ; XREF OUT: 0x00009442:word_9442
  000136E3  1465D4            aadd    #65h, AR5
  000136E6  A0A1              mov     *AR5, AC0
  000136E8  76000890          bfxtr   #8, AC0, AR1
  000136EC  12B094            cmpu    AR3 == AR1, TC1
  000136EF  21                || nop
  000136F0  04643A            bcc     loc_1372D, TC1  ; XREF OUT: 0x0001372D:loc_1372D
  000136F3  C931004A21        mov     AR1, *(#word_9442)  ; XREF OUT: 0x00009442:word_9442
  000136F8  041922            bcc     loc_1371D, AR1 != #0  ; XREF OUT: 0x0001371D:loc_1371D
  000136FB  641A              bcc     loc_13705, AR2 != #0  ; XREF OUT: 0x00013705:loc_13705
  000136FD  6C012517          call    sub_12517  ; XREF OUT: 0x00012517:sub_12517
  00013701  A0A1              mov     *AR5, AC0
  00013703  4A28              b       loc_1372D  ; XREF OUT: 0x0001372D:loc_1372D
loc_13705:
  ; XREF IN: 0x000136FB(Code_Near_Jump)
  00013705  46B3              bset    INTM
  00013707  20                nop
  00013708  20                nop
  00013709  20                nop
  0001370A  20                nop
  0001370B  20                nop
  0001370C  A9511C0A          mov     port(#1C0Ah), AR1
  00013710  EC1892            bclr    @0Ch, AR1
  00013713  C9511C0A          mov     AR1, port(#1C0Ah)
  00013717  46B2              bclr    INTM
  00013719  A0A1              mov     *AR5, AC0
  0001371B  4A10              b       loc_1372D  ; XREF OUT: 0x0001372D:loc_1372D
loc_1371D:
  ; XREF IN: 0x000136F8(Code_Near_Jump)
  0001371D  641A              bcc     loc_13727, AR2 != #0  ; XREF OUT: 0x00013727:loc_13727
  0001371F  6C012618          call    sub_12618  ; XREF OUT: 0x00012618:sub_12618
  00013723  A0A1              mov     *AR5, AC0
  00013725  4A06              b       loc_1372D  ; XREF OUT: 0x0001372D:loc_1372D
loc_13727:
  ; XREF IN: 0x0001371D(Code_Near_Jump)
  00013727  6C012460          call    sub_12460  ; XREF OUT: 0x00012460:sub_12460
  0001372B  A0A1              mov     *AR5, AC0
loc_1372D:
  ; XREF IN: 0x000136F0(Code_Near_Jump), 0x00013703(Code_Near_Jump), 0x0001371B(Code_Near_Jump), 0x00013725(Code_Near_Jump)
  0001372D  76000290          bfxtr   #2, AC0, AR1
  00013731  AA31004A1F        mov     *(#word_943E), AR2  ; XREF OUT: 0x0000943E:word_943E
  00013736  12A094            cmpu    AR2 == AR1, TC1
  00013739  21                || nop
  0001373A  65E4              bcc     loc_13747, TC1  ; XREF OUT: 0x00013747:loc_13747
  0001373C  C931004A1F        mov     AR1, *(#word_943E)  ; XREF OUT: 0x0000943E:word_943E
  00013741  6C01463B          call    sub_1463B  ; XREF OUT: 0x0001463B:sub_1463B
  00013745  A0A1              mov     *AR5, AC0
loc_13747:
  ; XREF IN: 0x0001373A(Code_Near_Jump)
  00013747  76000490          bfxtr   #4, AC0, AR1
  0001374B  AA31004A20        mov     *(#word_9440), AR2  ; XREF OUT: 0x00009440:word_9440
  00013750  12A094            cmpu    AR2 == AR1, TC1
  00013753  21                || nop
  00013754  046421            bcc     loc_13778, TC1  ; XREF OUT: 0x00013778:loc_13778
  00013757  C931004A20        mov     AR1, *(#word_9440)  ; XREF OUT: 0x00009440:word_9440
  0001375C  AA31004A22        mov     *(#word_9444), AR2  ; XREF OUT: 0x00009444:word_9444
  00013761  6499              bcc     loc_1376C, AR1 != #0  ; XREF OUT: 0x0001376C:loc_1376C
  00013763  041A12            bcc     loc_13778, AR2 != #0  ; XREF OUT: 0x00013778:loc_13778
  00013766  6C01226F          call    sub_1226F  ; XREF OUT: 0x0001226F:sub_1226F
  0001376A  4A0C              b       loc_13778  ; XREF OUT: 0x00013778:loc_13778
loc_1376C:
  ; XREF IN: 0x00013761(Code_Near_Jump)
  0001376C  631A              bcc     loc_13774, AR2 != #0  ; XREF OUT: 0x00013774:loc_13774
  0001376E  6C01228B          call    sub_1228B  ; XREF OUT: 0x0001228B:sub_1228B
  00013772  4A04              b       loc_13778  ; XREF OUT: 0x00013778:loc_13778
loc_13774:
  ; XREF IN: 0x0001376C(Code_Near_Jump)
  00013774  6C012256          call    sub_12256  ; XREF OUT: 0x00012256:sub_12256
loc_13778:
  ; XREF IN: 0x00013754(Code_Near_Jump), 0x00013763(Code_Near_Jump), 0x0001376A(Code_Near_Jump), 0x00013772(Code_Near_Jump)
  00013778  A031003F66        mov     *(#word_7ECC), AC0  ; XREF OUT: 0x00007ECC:word_7ECC
  0001377D  76008090          bfxtr   #80h, AC0, AR1
  00013781  C931004A1C        mov     AR1, *(#word_9438)  ; XREF OUT: 0x00009438:word_9438
  00013786  0600C2            b       loc_1384B  ; XREF OUT: 0x0001384B:loc_1384B
loc_13789:
  ; XREF IN: 0x00013483(Code_Near_Jump)
  00013789  DC3100004570      btst    #0, *(#word_8AE0), TC1  ; XREF OUT: 0x00008AE0:word_8AE0
  0001378F  6264              bcc     loc_13795, TC1  ; XREF OUT: 0x00013795:loc_13795
  00013791  6C01619A          call    sub_1619A  ; XREF OUT: 0x0001619A:sub_1619A
loc_13795:
  ; XREF IN: 0x0001378F(Code_Near_Jump)
  00013795  F5310001004570    or      #1, *(#word_8AE0)  ; XREF OUT: 0x00008AE0:word_8AE0
  0001379C  0600AC            b       loc_1384B  ; XREF OUT: 0x0001384B:loc_1384B
loc_1379F:
  ; XREF IN: 0x00013477(Code_Near_Jump)
  0001379F  146484            aadd    #64h, AR0
  000137A2  6C0122C5          call    sub_122C5  ; XREF OUT: 0x000122C5:sub_122C5
  000137A6  0600A2            b       loc_1384B  ; XREF OUT: 0x0001384B:loc_1384B
loc_137A9:
  ; XREF IN: 0x00013521(Code_Near_Jump)
  000137A9  146484            aadd    #64h, AR0
  000137AC  6C011E9A          call    sub_11E9A  ; XREF OUT: 0x00011E9A:sub_11E9A
  000137B0  060098            b       loc_1384B  ; XREF OUT: 0x0001384B:loc_1384B
loc_137B3:
  ; XREF IN: 0x00013515(Code_Near_Jump)
  000137B3  146484            aadd    #64h, AR0
  000137B6  6C0156AE          call    sub_156AE  ; XREF OUT: 0x000156AE:sub_156AE
  000137BA  06008E            b       loc_1384B  ; XREF OUT: 0x0001384B:loc_1384B
loc_137BD:
  ; XREF IN: 0x00013509(Code_Near_Jump)
  000137BD  146484            aadd    #64h, AR0
  000137C0  6C015752          call    sub_15752  ; XREF OUT: 0x00015752:sub_15752
  000137C4  060084            b       loc_1384B  ; XREF OUT: 0x0001384B:loc_1384B
loc_137C7:
  ; XREF IN: 0x000134D8(Code_Near_Jump)
  000137C7  146484            aadd    #64h, AR0
  000137CA  6C011F35          call    sub_11F35  ; XREF OUT: 0x00011F35:sub_11F35
  000137CE  06007A            b       loc_1384B  ; XREF OUT: 0x0001384B:loc_1384B
loc_137D1:
  ; XREF IN: 0x000134EF(Code_Near_Jump)
  000137D1  146484            aadd    #64h, AR0
  000137D4  6C015705          call    sub_15705  ; XREF OUT: 0x00015705:sub_15705
  000137D8  060070            b       loc_1384B  ; XREF OUT: 0x0001384B:loc_1384B
loc_137DB:
  ; XREF IN: 0x00013458(Code_Near_Jump)
  000137DB  EC31BE003F02      amar    *(#word_7E04), XAR3  ; XREF OUT: 0x00007E04:word_7E04
  000137E1  A96D0064          mov     *AR3(#64h), AR1
  000137E5  C931004A2E        mov     AR1, *(#word_945C)  ; XREF OUT: 0x0000945C:word_945C
  000137EA  A96D0065          mov     *AR3(#65h), AR1
  000137EE  C931004A2F        mov     AR1, *(#word_945E)  ; XREF OUT: 0x0000945E:word_945E
  000137F3  060055            b       loc_1384B  ; XREF OUT: 0x0001384B:loc_1384B
loc_137F6:
  ; XREF IN: 0x000134C2(Code_Near_Jump)
  000137F6  EC31BE003F02      amar    *(#word_7E04), XAR3  ; XREF OUT: 0x00007E04:word_7E04
  000137FC  A46D0064          mov     *AR3(#64h), T0
  00013800  A56D0065          mov     *AR3(#65h), T1
  00013804  6C0120A8          call    sub_120A8  ; XREF OUT: 0x000120A8:sub_120A8
  00013808  060040            b       loc_1384B  ; XREF OUT: 0x0001384B:loc_1384B
loc_1380B:
  ; XREF IN: 0x000134B6(Code_Near_Jump)
  0001380B  EC31BE003F02      amar    *(#word_7E04), XAR3  ; XREF OUT: 0x00007E04:word_7E04
  00013811  A46D0064          mov     *AR3(#64h), T0
  00013815  A56D0065          mov     *AR3(#65h), T1
  00013819  6C012151          call    sub_12151  ; XREF OUT: 0x00012151:sub_12151
  0001381D  4A2C              b       loc_1384B  ; XREF OUT: 0x0001384B:loc_1384B
loc_1381F:
  ; XREF IN: 0x000134AA(Code_Near_Jump)
  0001381F  EC31BE003F02      amar    *(#word_7E04), XAR3  ; XREF OUT: 0x00007E04:word_7E04
  00013825  A46D0064          mov     *AR3(#64h), T0
  00013829  A56D0065          mov     *AR3(#65h), T1
  0001382D  6C01209C          call    sub_1209C  ; XREF OUT: 0x0001209C:sub_1209C
  00013831  4A18              b       loc_1384B  ; XREF OUT: 0x0001384B:loc_1384B
loc_13833:
  ; XREF IN: 0x0001348F(Code_Near_Jump)
  00013833  A431003F66        mov     *(#word_7ECC), T0  ; XREF OUT: 0x00007ECC:word_7ECC
  00013838  6C011F2E          call    sub_11F2E  ; XREF OUT: 0x00011F2E:sub_11F2E
  0001383C  4A0D              b       loc_1384B  ; XREF OUT: 0x0001384B:loc_1384B
loc_1383E:
  ; XREF IN: 0x00013410(Code_Near_Jump)
  0001383E  E6310100456E      mov     #1, *(#word_8ADC)  ; XREF OUT: 0x00008ADC:word_8ADC
  00013844  4A05              b       loc_1384B  ; XREF OUT: 0x0001384B:loc_1384B
loc_13846:
  ; XREF IN: 0x000133F1(Code_Near_Jump)
  00013846  C93100456D        mov     AR1, *(#word_8ADA)  ; XREF OUT: 0x00008ADA:word_8ADA
loc_1384B:
  ; XREF IN: 0x00013430(Code_Near_Jump), 0x00013446(Code_Near_Jump), 0x0001349F(Code_Near_Jump), 0x000134C6(Code_Near_Jump), 0x000134FE(Code_Near_Jump), 0x00013525(Code_Near_Jump), 0x0001352D(Code_Near_Jump), 0x0001353B(Code_Near_Jump), ... (+18)
  0001384B  50D4              popboth XAR5
  0001384D  4804              ret
