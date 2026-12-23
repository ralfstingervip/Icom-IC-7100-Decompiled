; ============================================================================
; Function: sub_FFE1AC
; Address:  0x00FFE1AC - 0x00FFE216 (size=106 bytes, chunks=1)
; Callers (2):
;   <- 0x00FFE120 (SubLoader_Entry) [Code_Near_Call]
;   <- 0x00FFE240 (sub_FFE216) [Code_Near_Call]
; ============================================================================

sub_FFE1AC:
  ; XREF IN: 0x00FFE120(Code_Near_Call), 0x00FFE240(Code_Near_Call)
  00FFE1AC  01006DF2          push.l  er2
  00FFE1B0  01206DF4          stm.l   er4-er6, @-sp
  00FFE1B4  0F82              mov.l   er0, er2
  00FFE1B6  F001              mov.b   #1, r0h
  00FFE1B8  29E0              mov.b   @0xFFFFFFE0:8, r1l  ; XREF OUT: 0xFFFFFFE0
  00FFE1BA  7719              bld     #1, r1l
  00FFE1BC  454C              bcs     loc_FFE20A:8  ; XREF OUT: 0x00FFE20A:loc_FFE20A
  00FFE1BE  7A0500FF0001      mov.l   #dword_FF0001, er5  ; XREF OUT: 0x00FF0001:dword_FF0001
  00FFE1C4  7D507060          bset    #6, @er5  ; XREF OUT: 0x00FF0001:dword_FF0001
  00FFE1C8  7A0600FF055A      mov.l   #dword_FF055A, er6  ; XREF OUT: 0x00FF055A:dword_FF055A
  00FFE1CE  7D607040          bset    #4, @er6  ; XREF OUT: 0x00FF055A:dword_FF055A
  00FFE1D2  7FEA7250          bclr    #5, @0xFFFFFFEA:8  ; XREF OUT: 0xFFFFFFEA
loc_FFE1D6:
  ; XREF IN: 0x00FFE1DA(Code_Near_Jump)
  00FFE1D6  29E0              mov.b   @0xFFFFFFE0:8, r1l  ; XREF OUT: 0xFFFFFFE0
  00FFE1D8  7719              bld     #1, r1l
  00FFE1DA  44FA              bcc     loc_FFE1D6:8  ; XREF OUT: 0x00FFE1D6:loc_FFE1D6
  00FFE1DC  7A0400FF055C      mov.l   #0xFF055C, er4
  00FFE1E2  6849              mov.b   @er4, r1l  ; XREF OUT: 0x00FF055C
  00FFE1E4  0C91              mov.b   r1l, r1h
  00FFE1E6  E978              and.b   #0x78, r1l
  00FFE1E8  4714              beq     loc_FFE1FE:8  ; XREF OUT: 0x00FFE1FE:loc_FFE1FE
  00FFE1EA  E160              and.b   #0x60, r1h
  00FFE1EC  470A              beq     loc_FFE1F8:8  ; XREF OUT: 0x00FFE1F8:loc_FFE1F8
  00FFE1EE  6A2900FF055D      mov.b   @dword_FF055A+3:32, r1l  ; XREF OUT: 0x00FF055D
  00FFE1F4  68A9              mov.b   r1l, @er2
  00FFE1F6  1800              sub.b   r0h, r0h
loc_FFE1F8:
  ; XREF IN: 0x00FFE1EC(Code_Near_Jump)
  00FFE1F8  6848              mov.b   @er4, r0l
  00FFE1FA  E8C7              and.b   #0xC7, r0l
  00FFE1FC  68C8              mov.b   r0l, @er4
loc_FFE1FE:
  ; XREF IN: 0x00FFE1E8(Code_Near_Jump)
  00FFE1FE  7FEA7050          bset    #5, @0xFFFFFFEA:8  ; XREF OUT: 0xFFFFFFEA
  00FFE202  7D607240          bclr    #4, @er6
  00FFE206  7D507260          bclr    #6, @er5
loc_FFE20A:
  ; XREF IN: 0x00FFE1BC(Code_Near_Jump)
  00FFE20A  0C08              mov.b   r0h, r0l
  00FFE20C  01206D76          ldm.l   @sp+, er4-er6
  00FFE210  01006D72          pop.l   er2
  00FFE214  5470              rts
