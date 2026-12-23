; ============================================================================
; Function: sub_FFF54BD1
; Address:  0xFFF54BD1 - 0xFFF54CBF (size=238 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF28E1F (sub_FFF28C7C) [Code_Near_Call]
; Callees (13):
;   -> 0xFFF54E36 (sub_FFF54E36) [Code_Near_Call]
;   -> 0xFFF54DC9 (sub_FFF54DC9) [Code_Near_Call]
;   -> 0xFFF54CE6 (sub_FFF54CE6) [Code_Near_Call]
;   -> 0xFFF48A01 (sub_FFF48A01) [Code_Near_Call]
;   -> 0xFFF48A35 (sub_FFF48A35) [Code_Near_Call]
;   -> 0xFFF56523 (sub_FFF56523) [Code_Near_Call]
;   -> 0xFFF35CF7 (sub_FFF35CF7) [Code_Near_Call]
;   -> 0xFFF35D14 (sub_FFF35D14) [Code_Near_Call]
;   -> 0xFFF54D69 (sub_FFF54D69) [Code_Near_Call]
;   -> 0xFFF54D93 (sub_FFF54D93) [Code_Near_Call]
;   -> 0xFFF54920 (sub_FFF54920) [Code_Near_Call]
;   -> 0xFFF5498B (sub_FFF5498B) [Code_Near_Call]
;   -> 0xFFF35CCF (sub_FFF35CCF) [Code_Near_Call]
; ============================================================================

sub_FFF54BD1:
  ; XREF IN: 0xFFF28E1F(Code_Near_Call)
  FFF54BD1  6E6A              pushm   r6-r10
  FFF54BD3  6040              sub     #4, sp
  FFF54BD5  FB52E4DA0000      mov.l   #byte_DAE4, r5  ; XREF OUT: 0x0000DAE4:byte_DAE4
  FFF54BDB  F55701            btst    #7, 1[r5].b
  FFF54BDE  FCDB52            scgeu.l r5
  FFF54BE1  3BDB00            bne.w   loc_FFF54CBC  ; XREF OUT: 0xFFF54CBC:loc_FFF54CBC
  FFF54BE4  395202            bsr.w   sub_FFF54E36  ; XREF OUT: 0xFFF54E36:sub_FFF54E36
  FFF54BE7  EF16              mov.l   r1, r6
  FFF54BE9  39E001            bsr.w   sub_FFF54DC9  ; XREF OUT: 0xFFF54DC9:sub_FFF54DC9
  FFF54BEC  EF17              mov.l   r1, r7
  FFF54BEE  EF61              mov.l   r6, r1
  FFF54BF0  39F600            bsr.w   sub_FFF54CE6  ; XREF OUT: 0xFFF54CE6:sub_FFF54CE6
  FFF54BF3  EF18              mov.l   r1, r8
  FFF54BF5  050C3EFF          bsr.a   sub_FFF48A01  ; XREF OUT: 0xFFF48A01:sub_FFF48A01
  FFF54BF9  EF19              mov.l   r1, r9
  FFF54BFB  053A3EFF          bsr.a   sub_FFF48A35  ; XREF OUT: 0xFFF48A35:sub_FFF48A35
  FFF54BFF  6606              mov.l   #0, r6
  FFF54C01  EF1A              mov.l   r1, r10
  FFF54C03  EF63              mov.l   r6, r3
  FFF54C05  EF01              mov.l   sp, r1
  FFF54C07  EF62              mov.l   r6, r2
  FFF54C09  051A1900          bsr.a   sub_FFF56523  ; XREF OUT: 0xFFF56523:sub_FFF56523
  FFF54C0D  6107              cmp     #0, r7
  FFF54C0F  3A8300            beq.w   loc_FFF54C92  ; XREF OUT: 0xFFF54C92:loc_FFF54C92
  FFF54C12  6108              cmp     #0, r8
  FFF54C14  2044              beq.b   loc_FFF54C58  ; XREF OUT: 0xFFF54C58:loc_FFF54C58
  FFF54C16  5805              movu.b  4+var_4[sp], r5
  FFF54C18  FB42E8F10000      mov.l   #byte_F1E8, r4  ; XREF OUT: 0x0000F1E8:byte_F1E8
  FFF54C1E  F84400            mov.b   #0, [r4]
  FFF54C21  6135              cmp     #3, r5
  FFF54C23  210C              bne.b   loc_FFF54C2F  ; XREF OUT: 0xFFF54C2F:loc_FFF54C2F
  FFF54C25  FB527C0F0000      mov.l   #byte_F7C, r5  ; XREF OUT: 0x00000F7C:byte_F7C
  FFF54C2B  F056              bset    #6, [r5].b
  FFF54C2D  2E13              bra.b   loc_FFF54C40  ; XREF OUT: 0xFFF54C40:loc_FFF54C40
loc_FFF54C2F:
  ; XREF IN: 0xFFF54C23(Code_Near_Jump)
  FFF54C2F  6125              cmp     #2, r5
  FFF54C31  2111              bne.b   loc_FFF54C42  ; XREF OUT: 0xFFF54C42:loc_FFF54C42
  FFF54C33  FB527C0F0000      mov.l   #byte_F7C, r5  ; XREF OUT: 0x00000F7C:byte_F7C
  FFF54C39  F054              bset    #4, [r5].b
  FFF54C3B  F055              bset    #5, [r5].b
  FFF54C3D  F84401            mov.b   #1, [r4]
loc_FFF54C40:
  ; XREF IN: 0xFFF54C2D(Code_Near_Jump)
  FFF54C40  6616              mov.l   #1, r6
loc_FFF54C42:
  ; XREF IN: 0xFFF54C31(Code_Near_Jump)
  FFF54C42  FB42EAF10000      mov.l   #byte_F1EA, r4  ; XREF OUT: 0x0000F1EA:byte_F1EA
  FFF54C48  5845              movu.b  [r4], r5
  FFF54C4A  6105              cmp     #0, r5
  FFF54C4C  200C              beq.b   loc_FFF54C58  ; XREF OUT: 0xFFF54C58:loc_FFF54C58
  FFF54C4E  FB427C0F0000      mov.l   #byte_F7C, r4  ; XREF OUT: 0x00000F7C:byte_F7C
  FFF54C54  F9442701          mov.b   #1, 27h[r4]
loc_FFF54C58:
  ; XREF IN: 0xFFF54C14(Code_Near_Jump), 0xFFF54C4C(Code_Near_Jump)
  FFF54C58  6109              cmp     #0, r9
  FFF54C5A  2013              beq.b   loc_FFF54C6D  ; XREF OUT: 0xFFF54C6D:loc_FFF54C6D
  FFF54C5C  6108              cmp     #0, r8
  FFF54C5E  1D                bne.s   loc_FFF54C63  ; XREF OUT: 0xFFF54C63:loc_FFF54C63
  FFF54C5F  610A              cmp     #0, r10
  FFF54C61  200C              beq.b   loc_FFF54C6D  ; XREF OUT: 0xFFF54C6D:loc_FFF54C6D
loc_FFF54C63:
  ; XREF IN: 0xFFF54C5E(Code_Near_Jump)
  FFF54C63  FB527C0F0000      mov.l   #byte_F7C, r5  ; XREF OUT: 0x00000F7C:byte_F7C
  FFF54C69  F057              bset    #7, [r5].b
  FFF54C6B  6616              mov.l   #1, r6
loc_FFF54C6D:
  ; XREF IN: 0xFFF54C5A(Code_Near_Jump), 0xFFF54C61(Code_Near_Jump)
  FFF54C6D  058A10FE          bsr.a   sub_FFF35CF7  ; XREF OUT: 0xFFF35CF7:sub_FFF35CF7
  FFF54C71  FB427C0F0000      mov.l   #byte_F7C, r4  ; XREF OUT: 0x00000F7C:byte_F7C
  FFF54C77  594527            movu.b  27h[r4], r5
  FFF54C7A  6115              cmp     #1, r5
  FFF54C7C  2110              bne.b   loc_FFF54C8C  ; XREF OUT: 0xFFF54C8C:loc_FFF54C8C
  FFF54C7E  FB527C0F0000      mov.l   #byte_F7C, r5  ; XREF OUT: 0x00000F7C:byte_F7C
  FFF54C84  F052              bset    #2, [r5].b
  FFF54C86  F9442702          mov.b   #2, 27h[r4]
  FFF54C8A  6616              mov.l   #1, r6
loc_FFF54C8C:
  ; XREF IN: 0xFFF54C7C(Code_Near_Jump)
  FFF54C8C  058810FE          bsr.a   sub_FFF35D14  ; XREF OUT: 0xFFF35D14:sub_FFF35D14
  FFF54C90  2E23              bra.b   loc_FFF54CB3  ; XREF OUT: 0xFFF54CB3:loc_FFF54CB3
loc_FFF54C92:
  ; XREF IN: 0xFFF54C0F(Code_Near_Jump)
  FFF54C92  39D700            bsr.w   sub_FFF54D69  ; XREF OUT: 0xFFF54D69:sub_FFF54D69
  FFF54C95  39FE00            bsr.w   sub_FFF54D93  ; XREF OUT: 0xFFF54D93:sub_FFF54D93
  FFF54C98  FB427C0F0000      mov.l   #byte_F7C, r4  ; XREF OUT: 0x00000F7C:byte_F7C
  FFF54C9E  594527            movu.b  27h[r4], r5
  FFF54CA1  6105              cmp     #0, r5
  FFF54CA3  2010              beq.b   loc_FFF54CB3  ; XREF OUT: 0xFFF54CB3:loc_FFF54CB3
  FFF54CA5  397BFC            bsr.w   sub_FFF54920  ; XREF OUT: 0xFFF54920:sub_FFF54920
  FFF54CA8  39E3FC            bsr.w   sub_FFF5498B  ; XREF OUT: 0xFFF5498B:sub_FFF5498B
  FFF54CAB  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF54CB1  F054              bset    #4, [r5].b
loc_FFF54CB3:
  ; XREF IN: 0xFFF54C90(Code_Near_Jump), 0xFFF54CA3(Code_Near_Jump)
  FFF54CB3  6106              cmp     #0, r6
  FFF54CB5  17                beq.s   loc_FFF54CBC  ; XREF OUT: 0xFFF54CBC:loc_FFF54CBC
  FFF54CB6  6621              mov.l   #2, r1
  FFF54CB8  051710FE          bsr.a   sub_FFF35CCF  ; XREF OUT: 0xFFF35CCF:sub_FFF35CCF
loc_FFF54CBC:
  ; XREF IN: 0xFFF54BE1(Code_Near_Jump), 0xFFF54CB5(Code_Near_Jump)
  FFF54CBC  3F6A06            rtsd    #18h, r6-r10
