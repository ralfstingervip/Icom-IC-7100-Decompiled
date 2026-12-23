; ============================================================================
; Function: sub_FFF48926
; Address:  0xFFF48926 - 0xFFF48938 (size=18 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF49007 (sub_FFF48F53) [Code_Near_Call]
;   <- 0xFFF490A2 (sub_FFF49014) [Code_Near_Call]
; ============================================================================

sub_FFF48926:
  ; XREF IN: 0xFFF49007(Code_Near_Call), 0xFFF490A2(Code_Near_Call)
  FFF48926  FB42D3E90000      mov.l   #byte_E9D3, r4  ; XREF OUT: 0x0000E9D3:byte_E9D3
  FFF4892C  FB52A5E10000      mov.l   #byte_E1A5, r5  ; XREF OUT: 0x0000E1A5:byte_E1A5
  FFF48932  F84478            mov.b   #78h, [r4] ; 'x'
  FFF48935  F052              bset    #2, [r5].b
  FFF48937  02                rts
