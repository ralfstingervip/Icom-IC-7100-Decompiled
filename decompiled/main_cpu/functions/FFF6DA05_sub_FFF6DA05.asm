; ============================================================================
; Function: sub_FFF6DA05
; Address:  0xFFF6DA05 - 0xFFF6DA17 (size=18 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF6D938 (sub_FFF6D91D) [Code_Near_Call]
;   <- 0xFFF6D976 (sub_FFF6D976) [Code_Near_Call]
; ============================================================================

sub_FFF6DA05:
  ; XREF IN: 0xFFF6D938(Code_Near_Call), 0xFFF6D976(Code_Near_Call)
  FFF6DA05  FB22EFD0F9FF      mov.l   #unk_FFF9D0EF, r2  ; XREF OUT: 0xFFF9D0EF:unk_FFF9D0EF
  FFF6DA0B  FB12BE200100      mov.l   #byte_120BE, r1  ; XREF OUT: 0x000120BE:byte_120BE
  FFF6DA11  754385            mov.l   #-7Bh, r3
  FFF6DA14  7F8F              smovf
  FFF6DA16  02                rts
