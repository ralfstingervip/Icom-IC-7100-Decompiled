; ============================================================================
; Function: sub_FFF703CC
; Address:  0xFFF703CC - 0xFFF703DB (size=15 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF71691 (sub_FFF7167D) [Code_Near_Call]
;   <- 0xFFF71723 (sub_FFF7170F) [Code_Near_Call]
; ============================================================================

sub_FFF703CC:
  ; XREF IN: 0xFFF71691(Code_Near_Call), 0xFFF71723(Code_Near_Call)
  FFF703CC  FB5E02C008        mov.l   #byte_8C002, r5  ; XREF OUT: 0x0008C002:byte_8C002
  FFF703D1  F05B              bclr    #3, [r5].b
  FFF703D3  FB5E05C008        mov.l   #byte_8C005, r5  ; XREF OUT: 0x0008C005:byte_8C005
  FFF703D8  F05D              bclr    #5, [r5].b
  FFF703DA  02                rts
