; ============================================================================
; Function: sub_FFF1647D
; Address:  0xFFF1647D - 0xFFF164E3 (size=102 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF159A8 (sub_FFF158E9) [Code_Near_Call]
;   <- 0xFFF1631A (sub_FFF162F9) [Code_Near_Call]
;   <- 0xFFF163F4 (sub_FFF1632A) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF1604D (sub_FFF1604D) [Code_Near_Call]
;   -> 0xFFF15F59 (sub_FFF15F59) [Code_Near_Call]
;   -> 0xFFF15FD6 (sub_FFF15FD6) [Code_Near_Call]
; ============================================================================

sub_FFF1647D:
  ; XREF IN: 0xFFF159A8(Code_Near_Call), 0xFFF1631A(Code_Near_Call), 0xFFF163F4(Code_Near_Call)
  FFF1647D  7EA6              push.l  r6
  FFF1647F  6040              sub     #4, sp
  FFF16481  FB22E0050000      mov.l   #byte_5E0, r2  ; XREF OUT: 0x000005E0:byte_5E0
  FFF16487  EC24              mov.l   [r2], r4
  FFF16489  6611              mov.l   #1, r1
  FFF1648B  492405            add     5[r2], r4
  FFF1648E  5845              movu.b  [r4], r5
  FFF16490  755581            cmp     #-7Fh, r5
  FFF16493  2118              bne.b   loc_FFF164AB  ; XREF OUT: 0xFFF164AB:loc_FFF164AB
  FFF16495  B04D              movu.b  1[r4], r5
  FFF16497  755540            cmp     #40h, r5 ; '@'
  FFF1649A  2111              bne.b   loc_FFF164AB  ; XREF OUT: 0xFFF164AB:loc_FFF164AB
  FFF1649C  39B1FB            bsr.w   sub_FFF1604D  ; XREF OUT: 0xFFF1604D:sub_FFF1604D
  FFF1649F  F80420            mov.b   #20h, 4+var_4[sp] ; ' '
  FFF164A2  EF01              mov.l   sp, r1
  FFF164A4  6602              mov.l   #0, r2
  FFF164A6  39B3FA            bsr.w   sub_FFF15F59  ; XREF OUT: 0xFFF15F59:sub_FFF15F59
  FFF164A9  2E35              bra.b   loc_FFF164DE  ; XREF OUT: 0xFFF164DE:loc_FFF164DE
loc_FFF164AB:
  ; XREF IN: 0xFFF16493(Code_Near_Jump), 0xFFF1649A(Code_Near_Jump)
  FFF164AB  B42D              movu.b  11h[r2], r5
  FFF164AD  B4AB              movu.b  13h[r2], r3
  FFF164AF  751560            mul     #60h, r5 ; '`'
  FFF164B2  6C33              shll    #3, r3
  FFF164B4  FBF2FCEAF7FF      mov.l   #unk_FFF7EAFC, r15  ; XREF OUT: 0xFFF7EAFC:unk_FFF7EAFC
  FFF164BA  4B35              add     r3, r5
  FFF164BC  B5A4              movu.b  16h[r2], r4
  FFF164BE  4B5F              add     r5, r15
  FFF164C0  58F6              movu.b  [r15], r6
  FFF164C2  45F401            cmp     1[r15], r4
  FFF164C5  201B              beq.b   loc_FFF164E0  ; XREF OUT: 0xFFF164E0:loc_FFF164E0
  FFF164C7  6613              mov.l   #1, r3
  FFF164C9  6106              cmp     #0, r6
  FFF164CB  13                beq.s   loc_FFF164CE  ; XREF OUT: 0xFFF164CE:loc_FFF164CE
  FFF164CC  6623              mov.l   #2, r3
loc_FFF164CE:
  ; XREF IN: 0xFFF164CB(Code_Near_Jump)
  FFF164CE  EDF201            mov.l   4[r15], r2
  FFF164D1  EF01              mov.l   sp, r1
  FFF164D3  4B42              add     r4, r2
  FFF164D5  7F8F              smovf
  FFF164D7  EF01              mov.l   sp, r1
  FFF164D9  EF62              mov.l   r6, r2
  FFF164DB  39FBFA            bsr.w   sub_FFF15FD6  ; XREF OUT: 0xFFF15FD6:sub_FFF15FD6
loc_FFF164DE:
  ; XREF IN: 0xFFF164A9(Code_Near_Jump)
  FFF164DE  6601              mov.l   #0, r1
loc_FFF164E0:
  ; XREF IN: 0xFFF164C5(Code_Near_Jump)
  FFF164E0  3F6602            rtsd    #8, r6-r6
