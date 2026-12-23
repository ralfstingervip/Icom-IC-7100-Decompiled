; ============================================================================
; Function: sub_FFF36ECD
; Address:  0xFFF36ECD - 0xFFF36ED6 (size=9 bytes, chunks=1)
; Callers (12):
;   <- 0xFFF0F5A3 (sub_FFF0F487) [Code_Near_Call]
;   <- 0xFFF10990 (sub_FFF107BA) [Code_Near_Call]
;   <- 0xFFF1E44D (sub_FFF1E125) [Code_Near_Call]
;   <- 0xFFF1E455 (sub_FFF1E125) [Code_Near_Call]
;   <- 0xFFF1E45C (sub_FFF1E125) [Code_Near_Call]
;   <- 0xFFF1F8E1 (sub_FFF239AC) [Code_Near_Call]
;   <- 0xFFF1F8F1 (sub_FFF239AC) [Code_Near_Call]
;   <- 0xFFF21051 (sub_FFF2103B) [Code_Near_Call]
;   <- 0xFFF268DB (sub_FFF268D9) [Code_Near_Call]
;   <- 0xFFF36ED8 (sub_FFF36ED6) [Code_Near_Call]
;   <- 0xFFF3BF1C (sub_FFF3BEEE) [Code_Near_Call]
;   <- 0xFFF4E904 (sub_FFF4E8EF) [Code_Near_Call]
; ============================================================================

sub_FFF36ECD:
  ; XREF IN: 0xFFF0F5A3(Code_Near_Call), 0xFFF10990(Code_Near_Call), 0xFFF1E44D(Code_Near_Call), 0xFFF1E455(Code_Near_Call), 0xFFF1E45C(Code_Near_Call), 0xFFF1F8E1(Code_Near_Call), 0xFFF1F8F1(Code_Near_Call), 0xFFF21051(Code_Near_Call), ... (+4)
  FFF36ECD  FB42AC070000      mov.l   #byte_7AC, r4  ; XREF OUT: 0x000007AC:byte_7AC
  FFF36ED3  5841              movu.b  [r4], r1
  FFF36ED5  02                rts
