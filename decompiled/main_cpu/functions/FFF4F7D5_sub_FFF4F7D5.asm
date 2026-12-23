; ============================================================================
; Function: sub_FFF4F7D5
; Address:  0xFFF4F7D5 - 0xFFF4F801 (size=44 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF5391E (sub_FFF537EE) [Code_Near_Call]
;   <- 0xFFF56638 (sub_FFF565B0) [Code_Near_Call]
; ============================================================================

sub_FFF4F7D5:
  ; XREF IN: 0xFFF5391E(Code_Near_Call), 0xFFF56638(Code_Near_Call)
  FFF4F7D5  FB52303E0000      mov.l   #byte_3E30, r5  ; XREF OUT: 0x00003E30:byte_3E30
  FFF4F7DB  F052              bset    #2, [r5].b
  FFF4F7DD  FB52383E0000      mov.l   #byte_3E38, r5  ; XREF OUT: 0x00003E38:byte_3E38
  FFF4F7E3  FB42F4E80000      mov.l   #byte_E8F4, r4  ; XREF OUT: 0x0000E8F4:byte_E8F4
  FFF4F7E9  F052              bset    #2, [r5].b
  FFF4F7EB  F84400            mov.b   #0, [r4]
  FFF4F7EE  754434            mov.l   #34h, r4 ; '4'
  FFF4F7F1  FB52543E0000      mov.l   #byte_3E54, r5  ; XREF OUT: 0x00003E54:byte_3E54
loc_FFF4F7F7:
  ; XREF IN: 0xFFF4F7FE(Code_Near_Jump)
  FFF4F7F7  F85400            mov.b   #0, [r5]
  FFF4F7FA  6245              add     #4, r5
  FFF4F7FC  6014              sub     #1, r4
  FFF4F7FE  21F9              bne.b   loc_FFF4F7F7  ; XREF OUT: 0xFFF4F7F7:loc_FFF4F7F7
  FFF4F800  02                rts
