; ============================================================================
; Function: sub_2A509
; Address:  0x0002A509 - 0x0002A589 (size=128 bytes, chunks=1)
; Callers (2):
;   <- 0x000266BA (sub_2668F) [Code_Near_Call]
;   <- 0x00026711 (sub_2668F) [Code_Near_Call]
; Callees (1):
;   -> 0x0002A589 (sub_2A589) [Code_Near_Call]
; ============================================================================

sub_2A509:
  ; XREF IN: 0x000266BA(Code_Near_Call), 0x00026711(Code_Near_Call)
  0002A509  4EFB              aadd    #-5, SP
  0002A50B  160169            mov     #16h, BRC0
  0002A50E  EB0008            mov     AC0, dbl(IER0)  ; XREF OUT: 0x00000000:MMR_IER0
  0002A511  76004028          mov     #40h, AC2
  0002A515  10A510            sfts    AC2, #16
  0002A518  3C01              mov     #0, AC1
  0002A51A  4A92              rptblocal loc_2A52E  ; XREF OUT: 0x0002A52E:loc_2A52E
  0002A51C  2203              mov     AC0, AC3
  0002A51E  5010              sftl    AC1, #1
  0002A520  2823              and     AC2, AC3
  0002A522  EC0016            bnot    @0, AC1
  0002A525  9E93              xccpart AC3 != #0
  0002A527  7D080031          and     #800h, AC1, AC3
  0002A52B  10A53F            sfts    AC2, #-1
loc_2A52E:
  ; XREF IN: 0x0002A51A(Data_Informational)
  0002A52E  7F047511          xor     #475h, AC1, AC1
  0002A532  9E93              xccpart AC3 != #0
  0002A534  3C34              mov     #3, T0
  0002A536  EC049E            amar    ST0_55, XAR1  ; XREF OUT: 0x00000004:MMR_ST0_55
  0002A539  3D05              || mov #0, T1
  0002A53B  EC008E            amar    IER0, XAR0  ; XREF OUT: 0x00000000:MMR_IER0
  0002A53E  3D0A              || mov #0, AR2
  0002A540  EB0418            mov     AC1, dbl(ST0_55)  ; XREF OUT: 0x00000004:MMR_ST0_55
  0002A543  3D0B              || mov #0, AR3
  0002A545  080041            call    sub_2A589  ; XREF OUT: 0x0002A589:sub_2A589
  0002A548  ED0008            mov     dbl(IER0), AC0  ; XREF OUT: 0x00000000:MMR_IER0
  0002A54B  9E94              xccpart T0 != #0
  0002A54D  041435            bcc     loc_2A585, T0 != #0  ; XREF OUT: 0x0002A585:loc_2A585
  0002A550  760366B8          mov     #366h, AR3
  0002A554  EC049E            amar    ST0_55, XAR1  ; XREF OUT: 0x00000004:MMR_ST0_55
  0002A557  3D1A              || mov #1, AR2
  0002A559  76036658          mov     #366h, T1
  0002A55D  EC008E            amar    IER0, XAR0  ; XREF OUT: 0x00000000:MMR_IER0
  0002A560  3D24              || mov #2, T0
  0002A562  080024            call    sub_2A589  ; XREF OUT: 0x0002A589:sub_2A589
  0002A565  ED0008            mov     dbl(IER0), AC0  ; XREF OUT: 0x00000000:MMR_IER0
  0002A568  9E94              xccpart T0 != #0
  0002A56A  041418            bcc     loc_2A585, T0 != #0  ; XREF OUT: 0x0002A585:loc_2A585
  0002A56D  7606CCB8          mov     #6CCh, AR3
  0002A571  EC049E            amar    ST0_55, XAR1  ; XREF OUT: 0x00000004:MMR_ST0_55
  0002A574  3D2A              || mov #2, AR2
  0002A576  7606CC58          mov     #6CCh, T1
  0002A57A  EC008E            amar    IER0, XAR0  ; XREF OUT: 0x00000000:MMR_IER0
  0002A57D  3D24              || mov #2, T0
  0002A57F  080007            call    sub_2A589  ; XREF OUT: 0x0002A589:sub_2A589
  0002A582  ED0008            mov     dbl(IER0), AC0  ; XREF OUT: 0x00000000:MMR_IER0
loc_2A585:
  ; XREF IN: 0x0002A54D(Code_Near_Jump), 0x0002A56A(Code_Near_Jump)
  0002A585  4E05              aadd    #5, SP
  0002A587  4804              ret
