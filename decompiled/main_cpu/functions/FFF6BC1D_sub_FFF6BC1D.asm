; ============================================================================
; Function: sub_FFF6BC1D
; Address:  0xFFF6BC1D - 0xFFF6BC31 (size=20 bytes, chunks=1)
; Callers (5):
;   <- 0xFFF0D7D4 (sub_FFF0D799) [Code_Near_Call]
;   <- 0xFFF0D875 (sub_FFF0D83B) [Code_Near_Call]
;   <- 0xFFF1CC58 (sub_FFF1CC36) [Code_Near_Call]
;   <- 0xFFF29185 (sub_FFF29139) [Code_Near_Call]
;   <- 0xFFF6974B (sub_FFF69424) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF3BF6F (sub_FFF3BF6F) [Code_Near_Call]
;   -> 0xFFF6BCC2 (sub_FFF6BCC2) [Code_Near_Jump]
; ============================================================================

sub_FFF6BC1D:
  ; XREF IN: 0xFFF0D7D4(Code_Near_Call), 0xFFF0D875(Code_Near_Call), 0xFFF1CC58(Code_Near_Call), 0xFFF29185(Code_Near_Call), 0xFFF6974B(Code_Near_Call)
  FFF6BC1D  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF6BC23  B94D              movu.w  0Ah[r4], r5
  FFF6BC25  755536            cmp     #36h, r5 ; '6'
  FFF6BC28  18                bne.s   loc_FFF6BC30  ; XREF OUT: 0xFFF6BC30:loc_FFF6BC30
  FFF6BC29  054603FD          bsr.a   sub_FFF3BF6F  ; XREF OUT: 0xFFF3BF6F:sub_FFF3BF6F
  FFF6BC2D  389500            bra.w   sub_FFF6BCC2  ; XREF OUT: 0xFFF6BCC2:sub_FFF6BCC2
loc_FFF6BC30:
  ; XREF IN: 0xFFF6BC28(Code_Near_Jump)
  FFF6BC30  02                rts
