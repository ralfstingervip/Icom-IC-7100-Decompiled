; ============================================================================
; Function: sub_FFF53046
; Address:  0xFFF53046 - 0xFFF53078 (size=50 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF3C83C (sub_FFF3C7F9) [Code_Near_Call]
;   <- 0xFFF3C923 (sub_FFF3C8E0) [Code_Near_Call]
;   <- 0xFFF3C9EE (sub_FFF3C9A1) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF53500 (sub_FFF53500) [Code_Near_Call]
;   -> 0xFFF53473 (sub_FFF53473) [Code_Near_Call]
;   -> 0xFFF533BF (sub_FFF533BF) [Code_Near_Call]
; ============================================================================

sub_FFF53046:
  ; XREF IN: 0xFFF3C83C(Code_Near_Call), 0xFFF3C923(Code_Near_Call), 0xFFF3C9EE(Code_Near_Call)
  FFF53046  FB4262EB0000      mov.l   #byte_EB62, r4  ; XREF OUT: 0x0000EB62:byte_EB62
  FFF5304C  C343              mov.b   r3, [r4]
  FFF5304E  C74185            mov.b   r1, 85h[r4]
  FFF53051  C74286            mov.b   r2, 86h[r4]
  FFF53054  5B21              movu.b  r2, r1
  FFF53056  39AA04            bsr.w   sub_FFF53500  ; XREF OUT: 0xFFF53500:sub_FFF53500
  FFF53059  FB4262EB0000      mov.l   #byte_EB62, r4  ; XREF OUT: 0x0000EB62:byte_EB62
  FFF5305F  594285            movu.b  85h[r4], r2
  FFF53062  FB1263EB0000      mov.l   #byte_EB63, r1  ; XREF OUT: 0x0000EB63:byte_EB63
  FFF53068  390B04            bsr.w   sub_FFF53473  ; XREF OUT: 0xFFF53473:sub_FFF53473
  FFF5306B  395403            bsr.w   sub_FFF533BF  ; XREF OUT: 0xFFF533BF:sub_FFF533BF
  FFF5306E  FB5262EB0000      mov.l   #byte_EB62, r5  ; XREF OUT: 0x0000EB62:byte_EB62
  FFF53074  F15F88            bclr    #7, 88h[r5].b
  FFF53077  02                rts
