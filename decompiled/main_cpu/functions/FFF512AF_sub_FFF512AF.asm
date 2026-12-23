; ============================================================================
; Function: sub_FFF512AF
; Address:  0xFFF512AF - 0xFFF512D3 (size=36 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF389C1 (sub_FFF389C1) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF521EF (sub_FFF521EF) [Code_Near_Call]
;   -> 0xFFF3C0ED (sub_FFF3C0ED) [Code_Near_Jump]
; ============================================================================

sub_FFF512AF:
  ; XREF IN: 0xFFF389C1(Code_Near_Call)
  FFF512AF  FB42C40C0000      mov.l   #byte_CC4, r4  ; XREF OUT: 0x00000CC4:byte_CC4
  FFF512B5  3C4800            mov.b   #0, 8[r4]
  FFF512B8  39370F            bsr.w   sub_FFF521EF  ; XREF OUT: 0xFFF521EF:sub_FFF521EF
  FFF512BB  FB12ADEA0000      mov.l   #byte_EAAD, r1  ; XREF OUT: 0x0000EAAD:byte_EAAD
  FFF512C1  FB22700D0000      mov.l   #byte_D70, r2  ; XREF OUT: 0x00000D70:byte_D70
  FFF512C7  75433F            mov.l   #3Fh, r3 ; '?'
  FFF512CA  7F8F              smovf
  FFF512CC  7541A9            mov.l   #-57h, r1
  FFF512CF  041EAEFE          bra.a   sub_FFF3C0ED  ; XREF OUT: 0xFFF3C0ED:sub_FFF3C0ED
