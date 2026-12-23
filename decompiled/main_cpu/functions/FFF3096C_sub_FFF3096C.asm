; ============================================================================
; Function: sub_FFF3096C
; Address:  0xFFF3096C - 0xFFF30996 (size=42 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF30AA5 (sub_FFF30996) [Code_Near_Call]
; ============================================================================

sub_FFF3096C:
  ; XREF IN: 0xFFF30AA5(Code_Near_Call)
  FFF3096C  5F11              movu.w  r1, r1
  FFF3096E  7701FFFF00        cmp     #0FFFFh, r1
  FFF30973  201F              beq.b   loc_FFF30992  ; XREF OUT: 0xFFF30992:loc_FFF30992
  FFF30975  FDC215            shll    #2, r1, r5
  FFF30978  FD74952D          divu    #2Dh, r5 ; '-'
  FFF3097C  5B55              movu.b  r5, r5
  FFF3097E  FD8154            shlr    #1, r5, r4
  FFF30981  6415              and     #1, r5
  FFF30983  4B54              add     r5, r4
  FFF30985  C324              mov.b   r4, [r2]
  FFF30987  5B44              movu.b  r4, r4
  FFF30989  755410            cmp     #10h, r4
  FFF3098C  2309              bltu.b  loc_FFF30995  ; XREF OUT: 0xFFF30995:loc_FFF30995
  FFF3098E  F82400            mov.b   #0, [r2]
  FFF30991  02                rts
loc_FFF30992:
  ; XREF IN: 0xFFF30973(Code_Near_Jump)
  FFF30992  F824FF            mov.b   #-1, [r2]
loc_FFF30995:
  ; XREF IN: 0xFFF3098C(Code_Near_Jump)
  FFF30995  02                rts
