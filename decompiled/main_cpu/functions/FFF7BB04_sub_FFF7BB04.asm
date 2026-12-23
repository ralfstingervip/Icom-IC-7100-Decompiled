; ============================================================================
; Function: sub_FFF7BB04
; Address:  0xFFF7BB04 - 0xFFF7BB78 (size=116 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF5B3C9 (sub_FFF5B1A0) [Code_Near_Call]
;   <- 0xFFF7ADF8 (sub_FFF7ADB7) [Code_Near_Call]
;   <- 0xFFF7C12A (sub_FFF7C0B4) [Code_Near_Call]
; ============================================================================

sub_FFF7BB04:
  ; XREF IN: 0xFFF5B3C9(Code_Near_Call), 0xFFF7ADF8(Code_Near_Call), 0xFFF7C12A(Code_Near_Call)
  FFF7BB04  6E67              pushm   r6-r7
  FFF7BB06  FB720000F07F      mov.l   #7FF00000h, r7
  FFF7BB0C  EF2E              mov.l   r2, r14
  FFF7BB0E  EF4F              mov.l   r4, r15
  FFF7BB10  FF4572            and     r7, r2, r5
  FFF7BB13  FF4674            and     r7, r4, r6
  FFF7BB16  7722FFFF0F        and     #0FFFFFh, r2
  FFF7BB1B  7724FFFF0F        and     #0FFFFFh, r4
  FFF7BB20  4775              cmp     r7, r5
  FFF7BB22  2033              beq.b   loc_FFF7BB55  ; XREF OUT: 0xFFF7BB55:loc_FFF7BB55
loc_FFF7BB24:
  ; XREF IN: 0xFFF7BB57(Code_Near_Jump)
  FFF7BB24  4776              cmp     r7, r6
  FFF7BB26  2038              beq.b   loc_FFF7BB5E  ; XREF OUT: 0xFFF7BB5E:loc_FFF7BB5E
loc_FFF7BB28:
  ; XREF IN: 0xFFF7BB60(Code_Near_Jump)
  FFF7BB28  6105              cmp     #0, r5
  FFF7BB2A  203D              beq.b   loc_FFF7BB67  ; XREF OUT: 0xFFF7BB67:loc_FFF7BB67
loc_FFF7BB2C:
  ; XREF IN: 0xFFF7BB69(Code_Near_Jump), 0xFFF7BB6D(Code_Near_Jump), 0xFFF7BB71(Code_Near_Jump)
  FFF7BB2C  EFF7              mov.l   r15, r7
  FFF7BB2E  FC37E7            xor     r14, r7
  FFF7BB31  271C              bn.b    loc_FFF7BB4D  ; XREF OUT: 0xFFF7BB4D:loc_FFF7BB4D
  FFF7BB33  7DFE              btst    #1Fh, r14
  FFF7BB35  210D              bne.b   loc_FFF7BB42  ; XREF OUT: 0xFFF7BB42:loc_FFF7BB42
  FFF7BB37  4313              sub     r1, r3
  FFF7BB39  FC03EF            sbb     r14, r15
  FFF7BB3C  FCDB13            scltu.l r1
  FFF7BB3F  3F6702            rtsd    #8, r6-r7
loc_FFF7BB42:
  ; XREF IN: 0xFFF7BB35(Code_Near_Jump)
  FFF7BB42  4331              sub     r3, r1
  FFF7BB44  FC03FE            sbb     r15, r14
  FFF7BB47  FCDB13            scltu.l r1
  FFF7BB4A  3F6702            rtsd    #8, r6-r7
loc_FFF7BB4D:
  ; XREF IN: 0xFFF7BB31(Code_Near_Jump)
  FFF7BB4D  610E              cmp     #0, r14
  FFF7BB4F  FCDB16            scpz.l  r1
  FFF7BB52  3F6702            rtsd    #8, r6-r7
loc_FFF7BB55:
  ; XREF IN: 0xFFF7BB22(Code_Near_Jump)
  FFF7BB55  5712              or      r1, r2
  FFF7BB57  20CD              beq.b   loc_FFF7BB24  ; XREF OUT: 0xFFF7BB24:loc_FFF7BB24
  FFF7BB59  6601              mov.l   #0, r1
  FFF7BB5B  3F6702            rtsd    #8, r6-r7
loc_FFF7BB5E:
  ; XREF IN: 0xFFF7BB26(Code_Near_Jump)
  FFF7BB5E  5734              or      r3, r4
  FFF7BB60  20C8              beq.b   loc_FFF7BB28  ; XREF OUT: 0xFFF7BB28:loc_FFF7BB28
  FFF7BB62  6601              mov.l   #0, r1
  FFF7BB64  3F6702            rtsd    #8, r6-r7
loc_FFF7BB67:
  ; XREF IN: 0xFFF7BB2A(Code_Near_Jump)
  FFF7BB67  6106              cmp     #0, r6
  FFF7BB69  21C3              bne.b   loc_FFF7BB2C  ; XREF OUT: 0xFFF7BB2C:loc_FFF7BB2C
  FFF7BB6B  5712              or      r1, r2
  FFF7BB6D  21BF              bne.b   loc_FFF7BB2C  ; XREF OUT: 0xFFF7BB2C:loc_FFF7BB2C
  FFF7BB6F  5734              or      r3, r4
  FFF7BB71  21BB              bne.b   loc_FFF7BB2C  ; XREF OUT: 0xFFF7BB2C:loc_FFF7BB2C
  FFF7BB73  6601              mov.l   #0, r1
  FFF7BB75  3F6702            rtsd    #8, r6-r7
