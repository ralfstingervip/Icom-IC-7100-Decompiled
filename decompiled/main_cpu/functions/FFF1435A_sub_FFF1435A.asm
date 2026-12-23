; ============================================================================
; Function: sub_FFF1435A
; Address:  0xFFF1435A - 0xFFF14378 (size=30 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF143B7 (sub_FFF143A6) [Code_Near_Call]
;   <- 0xFFF14429 (sub_FFF143A6) [Code_Near_Call]
;   <- 0xFFF14535 (sub_FFF14477) [Code_Near_Call]
; ============================================================================

sub_FFF1435A:
  ; XREF IN: 0xFFF143B7(Code_Near_Call), 0xFFF14429(Code_Near_Call), 0xFFF14535(Code_Near_Call)
  FFF1435A  FB52B88D0000      mov.l   #byte_8DB8, r5  ; XREF OUT: 0x00008DB8:byte_8DB8
  FFF14360  5854              movu.b  [r5], r4
  FFF14362  FB22BCE4F7FF      mov.l   #unk_FFF7E4BC, r2  ; XREF OUT: 0xFFF7E4BC:unk_FFF7E4BC
  FFF14368  6C44              shll    #4, r4
  FFF1436A  4B42              add     r4, r2
  FFF1436C  FB1230050000      mov.l   #byte_530, r1  ; XREF OUT: 0x00000530:byte_530
  FFF14372  754310            mov.l   #10h, r3
  FFF14375  7F8F              smovf
  FFF14377  02                rts
