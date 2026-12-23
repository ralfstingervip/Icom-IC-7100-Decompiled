; ============================================================================
; Function: sub_FFF3BD44
; Address:  0xFFF3BD44 - 0xFFF3BD55 (size=17 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF18B6C (sub_FFF18B18) [Code_Near_Call]
;   <- 0xFFF1EACB (sub_FFF1E125) [Code_Near_Call]
;   <- 0xFFF216DC (sub_FFF216C7) [Code_Near_Call]
;   <- 0xFFF3C168 (sub_FFF3C0ED) [Code_Near_Call]
; ============================================================================

sub_FFF3BD44:
  ; XREF IN: 0xFFF18B6C(Code_Near_Call), 0xFFF1EACB(Code_Near_Call), 0xFFF216DC(Code_Near_Call), 0xFFF3C168(Code_Near_Call)
  FFF3BD44  5F11              movu.w  r1, r1
  FFF3BD46  6605              mov.l   #0, r5
  FFF3BD48  755120            cmp     #20h, r1 ; ' '
  FFF3BD4B  15                beq.s   loc_FFF3BD50  ; XREF OUT: 0xFFF3BD50:loc_FFF3BD50
  FFF3BD4C  755121            cmp     #21h, r1 ; '!'
  FFF3BD4F  1B                bne.s   loc_FFF3BD52  ; XREF OUT: 0xFFF3BD52:loc_FFF3BD52
loc_FFF3BD50:
  ; XREF IN: 0xFFF3BD4B(Code_Near_Jump)
  FFF3BD50  6615              mov.l   #1, r5
loc_FFF3BD52:
  ; XREF IN: 0xFFF3BD4F(Code_Near_Jump)
  FFF3BD52  EF51              mov.l   r5, r1
  FFF3BD54  02                rts
