; ============================================================================
; Function: sub_FFF7A512
; Address:  0xFFF7A512 - 0xFFF7A535 (size=35 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF76C03 (sub_FFF76A90) [Code_Near_Call]
;   <- 0xFFF76CEF (sub_FFF76A90) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9FA1C: 'FS_TK'
; ============================================================================

sub_FFF7A512:
  ; XREF IN: 0xFFF76C03(Code_Near_Call), 0xFFF76CEF(Code_Near_Call)
  FFF7A512  6E67              pushm   r6-r7
  FFF7A514  EF25              mov.l   r2, r5
  FFF7A516  EF36              mov.l   r3, r6
  FFF7A518  EF17              mov.l   r1, r7
  FFF7A51A  FB221CFAF9FF      mov.l   #aFsTk, r2; "FS_TK"  ; XREF OUT: 0xFFF9FA1C:aFsTk
  FFF7A520  FB36FF            mov.l   #-1, r3
  FFF7A523  EF51              mov.l   r5, r1
  FFF7A525  7F83              scmpu
  FFF7A527  1E                bne.s   loc_FFF7A52D  ; XREF OUT: 0xFFF7A52D:loc_FFF7A52D
  FFF7A528  6216              add     #1, r6
  FFF7A52A  E376              mov.l   r6, [r7]
  FFF7A52C  0C                bra.s   loc_FFF7A530  ; XREF OUT: 0xFFF7A530:loc_FFF7A530
loc_FFF7A52D:
  ; XREF IN: 0xFFF7A527(Code_Near_Jump)
  FFF7A52D  F87603            mov.l   #3, [r7]
loc_FFF7A530:
  ; XREF IN: 0xFFF7A52C(Code_Near_Jump)
  FFF7A530  6601              mov.l   #0, r1
  FFF7A532  3F6702            rtsd    #8, r6-r7
