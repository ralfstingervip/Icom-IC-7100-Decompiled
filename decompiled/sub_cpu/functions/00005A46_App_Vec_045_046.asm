; ============================================================================
; Function: App_Vec_045_046
; Address:  0x00005A46 - 0x00005A8E (size=72 bytes, chunks=1)
; Callers (2):
;   <- 0x000040B4 (non-func) [Code_Near_Jump]
;   <- 0x000040B8 (non-func) [Code_Near_Jump]
; ============================================================================

App_Vec_045_046:
  ; XREF IN: 0x000040B4(Code_Near_Jump), 0x000040B8(Code_Near_Jump), 0x000040B4(Data_Offset), 0x000040B8(Data_Offset)
  00005A46  6DF2              push.w  r2
  00005A48  6A2200FF0565      mov.b   @dword_FF0562+3:32, r2h  ; XREF OUT: 0x00FF0565
  00005A4E  7A0100FF0564      mov.l   #(dword_FF0562+2), er1  ; XREF OUT: 0x00FF0564
  00005A54  6810              mov.b   @er1, r0h  ; XREF OUT: 0x00FF0564
  00005A56  F884              mov.b   #0x84, r0l
  00005A58  6898              mov.b   r0l, @er1  ; XREF OUT: 0x00FF0564
  00005A5A  E030              and.b   #0x30, r0h
  00005A5C  462C              bne     loc_5A8A:8  ; XREF OUT: 0x00005A8A:loc_5A8A
  00005A5E  6A08E1D2          mov.b   @0xFFFFE1D2:16, r0l  ; XREF OUT: 0xFFFFE1D2
  00005A62  A83C              cmp.b   #0x3C, r0l ; '<'
  00005A64  4502              bcs     loc_5A68:8  ; XREF OUT: 0x00005A68:loc_5A68
  00005A66  1888              sub.b   r0l, r0l
loc_5A68:
  ; XREF IN: 0x00005A64(Code_Near_Jump)
  00005A68  0C8A              mov.b   r0l, r2l
  00005A6A  0A08              inc.b   r0l
  00005A6C  0C81              mov.b   r0l, r1h
  00005A6E  1A80              sub.l   er0, er0
  00005A70  0CA8              mov.b   r2l, r0l
  00005A72  78006AA200FFE196  mov.b   r2h, @(byte_FFE196:32,er0)  ; XREF OUT: 0x00FFE196:byte_FFE196
  00005A7A  A13C              cmp.b   #0x3C, r1h ; '<'
  00005A7C  4502              bcs     loc_5A80:8  ; XREF OUT: 0x00005A80:loc_5A80
  00005A7E  1811              sub.b   r1h, r1h
loc_5A80:
  ; XREF IN: 0x00005A7C(Code_Near_Jump)
  00005A80  6A81E1D2          mov.b   r1h, @0xFFFFE1D2:16  ; XREF OUT: 0xFFFFE1D2
  00005A84  6A18E1D77030      bset    #3, @0xFFFFE1D7:16  ; XREF OUT: 0xFFFFE1D7
loc_5A8A:
  ; XREF IN: 0x00005A5C(Code_Near_Jump)
  00005A8A  6D72              pop.w   r2
  00005A8C  5470              rts
