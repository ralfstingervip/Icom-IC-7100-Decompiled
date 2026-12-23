; ============================================================================
; Function: sub_FFF35666
; Address:  0xFFF35666 - 0xFFF3567B (size=21 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF35835 (sub_FFF357DF) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF356F7 (sub_FFF356F7) [Code_Near_Call]
;   -> 0xFFF1AB9A (sub_FFF1AB9A) [Code_Near_Jump]
; ============================================================================

sub_FFF35666:
  ; XREF IN: 0xFFF35835(Code_Near_Call), 0xFFF85E60(Data_Offset)
  FFF35666  399100            bsr.w   sub_FFF356F7  ; XREF OUT: 0xFFF356F7:sub_FFF356F7
  FFF35669  FB32B6CAF8FF      mov.l   #unk_FFF8CAB6, r3  ; XREF OUT: 0xFFF8CAB6:unk_FFF8CAB6
  FFF3566F  FB22A8CAF8FF      mov.l   #unk_FFF8CAA8, r2  ; XREF OUT: 0xFFF8CAA8:unk_FFF8CAA8
  FFF35675  6674              mov.l   #7, r4
  FFF35677  042355FE          bra.a   sub_FFF1AB9A  ; XREF OUT: 0xFFF1AB9A:sub_FFF1AB9A
