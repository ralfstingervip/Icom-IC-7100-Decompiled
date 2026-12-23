; ============================================================================
; Function: sub_FFF35855
; Address:  0xFFF35855 - 0xFFF3587F (size=42 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3E5EC (sub_FFF3E55A) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF355BD (sub_FFF355BD) [Code_Near_Call]
;   -> 0xFFF1AB9A (sub_FFF1AB9A) [Code_Near_Call]
; ============================================================================

sub_FFF35855:
  ; XREF IN: 0xFFF3E5EC(Code_Near_Call)
  FFF35855  FB5285DA0000      mov.l   #byte_DA85, r5  ; XREF OUT: 0x0000DA85:byte_DA85
  FFF3585B  6601              mov.l   #0, r1
  FFF3585D  F455              btst    #5, [r5].b
  FFF3585F  201D              beq.b   loc_FFF3587C  ; XREF OUT: 0xFFF3587C:loc_FFF3587C
  FFF35861  395CFD            bsr.w   sub_FFF355BD  ; XREF OUT: 0xFFF355BD:sub_FFF355BD
  FFF35864  FB3244CCF8FF      mov.l   #unk_FFF8CC44, r3  ; XREF OUT: 0xFFF8CC44:unk_FFF8CC44
  FFF3586A  FB223CCCF8FF      mov.l   #unk_FFF8CC3C, r2  ; XREF OUT: 0xFFF8CC3C:unk_FFF8CC3C
  FFF35870  6644              mov.l   #4, r4
  FFF35872  052853FE          bsr.a   sub_FFF1AB9A  ; XREF OUT: 0xFFF1AB9A:sub_FFF1AB9A
  FFF35876  5B11              movu.b  r1, r1
  FFF35878  FD74511C          min     #1Ch, r1
loc_FFF3587C:
  ; XREF IN: 0xFFF3585F(Code_Near_Jump)
  FFF3587C  5B11              movu.b  r1, r1
  FFF3587E  02                rts
