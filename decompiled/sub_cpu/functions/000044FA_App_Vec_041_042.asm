; ============================================================================
; Function: App_Vec_041_042
; Address:  0x000044FA - 0x00004522 (size=40 bytes, chunks=1)
; Callers (2):
;   <- 0x000040A4 (non-func) [Code_Near_Jump]
;   <- 0x000040A8 (non-func) [Code_Near_Jump]
; ============================================================================

App_Vec_041_042:
  ; XREF IN: 0x000040A4(Code_Near_Jump), 0x000040A8(Code_Near_Jump), 0x000040A4(Data_Offset), 0x000040A8(Data_Offset)
  000044FA  7A0100FF055C      mov.l   #(dword_FF055A+2), er1  ; XREF OUT: 0x00FF055C
  00004500  7D107260          bclr    #6, @er1  ; XREF OUT: 0x00FF055C
  00004504  6A3800FF055A7260  bclr    #6, @dword_FF055A:32  ; XREF OUT: 0x00FF055A:dword_FF055A
  0000450C  6818              mov.b   @er1, r0l  ; XREF OUT: 0x00FF055C
  0000450E  7758              bld     #5, r0l
  00004510  4408              bcc     loc_451A:8  ; XREF OUT: 0x0000451A:loc_451A
  00004512  7D107250          bclr    #5, @er1  ; XREF OUT: 0x00FF055C
  00004516  F803              mov.b   #3, r0l
  00004518  4002              bra     loc_451C:8  ; XREF OUT: 0x0000451C:loc_451C
loc_451A:
  ; XREF IN: 0x00004510(Code_Near_Jump)
  0000451A  1888              sub.b   r0l, r0l
loc_451C:
  ; XREF IN: 0x00004518(Code_Near_Jump)
  0000451C  6A88E285          mov.b   r0l, @0xFFFFE285:16  ; XREF OUT: 0xFFFFE285
  00004520  5470              rts
