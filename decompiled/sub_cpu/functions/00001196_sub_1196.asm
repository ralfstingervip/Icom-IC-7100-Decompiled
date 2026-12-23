; ============================================================================
; Function: sub_1196
; Address:  0x00001196 - 0x00001200 (size=106 bytes, chunks=1)
; Callers (3):
;   <- 0x0000122A (sub_1200) [Code_Near_Call]
;   <- 0x000012C0 (sub_12AC) [Code_Near_Call]
;   <- 0x000012F2 (sub_12E4) [Code_Near_Call]
; ============================================================================

sub_1196:
  ; XREF IN: 0x0000122A(Code_Near_Call), 0x000012C0(Code_Near_Call), 0x000012F2(Code_Near_Call)
  00001196  01006DF2          push.l  er2
  0000119A  01206DF4          stm.l   er4-er6, @-sp
  0000119E  0F82              mov.l   er0, er2
  000011A0  F001              mov.b   #1, r0h
  000011A2  29E0              mov.b   @0xFFFFFFE0:8, r1l  ; XREF OUT: 0xFFFFFFE0
  000011A4  7719              bld     #1, r1l
  000011A6  454C              bcs     loc_11F4:8  ; XREF OUT: 0x000011F4:loc_11F4
  000011A8  7A0500FF0001      mov.l   #dword_FF0001, er5  ; XREF OUT: 0x00FF0001:dword_FF0001
  000011AE  7D507060          bset    #6, @er5  ; XREF OUT: 0x00FF0001:dword_FF0001
  000011B2  7A0600FF055A      mov.l   #dword_FF055A, er6  ; XREF OUT: 0x00FF055A:dword_FF055A
  000011B8  7D607040          bset    #4, @er6  ; XREF OUT: 0x00FF055A:dword_FF055A
  000011BC  7FEA7250          bclr    #5, @0xFFFFFFEA:8  ; XREF OUT: 0xFFFFFFEA
loc_11C0:
  ; XREF IN: 0x000011C4(Code_Near_Jump)
  000011C0  29E0              mov.b   @0xFFFFFFE0:8, r1l  ; XREF OUT: 0xFFFFFFE0
  000011C2  7719              bld     #1, r1l
  000011C4  44FA              bcc     loc_11C0:8  ; XREF OUT: 0x000011C0:loc_11C0
  000011C6  7A0400FF055C      mov.l   #0xFF055C, er4
  000011CC  6849              mov.b   @er4, r1l  ; XREF OUT: 0x00FF055C
  000011CE  0C91              mov.b   r1l, r1h
  000011D0  E978              and.b   #0x78, r1l
  000011D2  4714              beq     loc_11E8:8  ; XREF OUT: 0x000011E8:loc_11E8
  000011D4  E160              and.b   #0x60, r1h
  000011D6  470A              beq     loc_11E2:8  ; XREF OUT: 0x000011E2:loc_11E2
  000011D8  6A2900FF055D      mov.b   @dword_FF055A+3:32, r1l  ; XREF OUT: 0x00FF055D
  000011DE  68A9              mov.b   r1l, @er2
  000011E0  1800              sub.b   r0h, r0h
loc_11E2:
  ; XREF IN: 0x000011D6(Code_Near_Jump)
  000011E2  6848              mov.b   @er4, r0l
  000011E4  E8C7              and.b   #0xC7, r0l
  000011E6  68C8              mov.b   r0l, @er4
loc_11E8:
  ; XREF IN: 0x000011D2(Code_Near_Jump)
  000011E8  7FEA7050          bset    #5, @0xFFFFFFEA:8  ; XREF OUT: 0xFFFFFFEA
  000011EC  7D607240          bclr    #4, @er6
  000011F0  7D507260          bclr    #6, @er5
loc_11F4:
  ; XREF IN: 0x000011A6(Code_Near_Jump)
  000011F4  0C08              mov.b   r0h, r0l
  000011F6  01206D76          ldm.l   @sp+, er4-er6
  000011FA  01006D72          pop.l   er2
  000011FE  5470              rts
