; ============================================================================
; Function: sub_5692
; Address:  0x00005692 - 0x000056B6 (size=36 bytes, chunks=1)
; Callers (1):
;   <- 0x00004304 (sub_4272) [Code_Near_Call]
; ============================================================================

sub_5692:
  ; XREF IN: 0x00004304(Code_Near_Call)
  00005692  7FDC7230          bclr    #3, @0xFFFFFFDC:8  ; XREF OUT: 0xFFFFFFDC
  00005696  1888              sub.b   r0l, r0l
  00005698  6AA800FF05D4      mov.b   r0l, @byte_FF05D4:32  ; XREF OUT: 0x00FF05D4:byte_FF05D4
  0000569E  7A0000FF05D6      mov.l   #dword_FF05D6, er0  ; XREF OUT: 0x00FF05D6:dword_FF05D6
  000056A4  7D007060          bset    #6, @er0  ; XREF OUT: 0x00FF05D6:dword_FF05D6
  000056A8  1899              sub.b   r1l, r1l
  000056AA  6AA900FF05D5      mov.b   r1l, @byte_FF05D5:32  ; XREF OUT: 0x00FF05D5:byte_FF05D5
  000056B0  7D007070          bset    #7, @er0  ; XREF OUT: 0x00FF05D6:dword_FF05D6
  000056B4  5470              rts
