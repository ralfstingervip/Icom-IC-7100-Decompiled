; ============================================================================
; Function: sub_FFF57811
; Address:  0xFFF57811 - 0xFFF57845 (size=52 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF58CCA (sub_FFF58C9A) [Code_Near_Call]
;   <- 0xFFF58D44 (sub_FFF58CD1) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF57201 (sub_FFF57201) [Code_Near_Call]
;   -> 0xFFF577FA (sub_FFF577FA) [Code_Near_Call]
;   -> 0xFFF57405 (sub_FFF57405) [Code_Near_Call]
;   -> 0xFFF57435 (sub_FFF57435) [Code_Near_Call]
;   -> 0xFFF57805 (sub_FFF57805) [Code_Near_Call]
; ============================================================================

sub_FFF57811:
  ; XREF IN: 0xFFF58CCA(Code_Near_Call), 0xFFF58D44(Code_Near_Call)
  FFF57811  6E68              pushm   r6-r8
  FFF57813  EF16              mov.l   r1, r6
  FFF57815  5F27              movu.w  r2, r7
  FFF57817  5B38              movu.b  r3, r8
  FFF57819  39E8F9            bsr.w   sub_FFF57201  ; XREF OUT: 0xFFF57201:sub_FFF57201
  FFF5781C  5F66              movu.w  r6, r6
  FFF5781E  4716              cmp     r1, r6
  FFF57820  2A0B              bgt.b   loc_FFF5782B  ; XREF OUT: 0xFFF5782B:loc_FFF5782B
  FFF57822  4771              cmp     r7, r1
  FFF57824  2A07              bgt.b   loc_FFF5782B  ; XREF OUT: 0xFFF5782B:loc_FFF5782B
  FFF57826  EF81              mov.l   r8, r1
  FFF57828  39D2FF            bsr.w   sub_FFF577FA  ; XREF OUT: 0xFFF577FA:sub_FFF577FA
loc_FFF5782B:
  ; XREF IN: 0xFFF57820(Code_Near_Jump), 0xFFF57824(Code_Near_Jump)
  FFF5782B  39DAFB            bsr.w   sub_FFF57405  ; XREF OUT: 0xFFF57405:sub_FFF57405
  FFF5782E  6111              cmp     #1, r1
  FFF57830  2112              bne.b   loc_FFF57842  ; XREF OUT: 0xFFF57842:loc_FFF57842
  FFF57832  3903FC            bsr.w   sub_FFF57435  ; XREF OUT: 0xFFF57435:sub_FFF57435
  FFF57835  4716              cmp     r1, r6
  FFF57837  2A0B              bgt.b   loc_FFF57842  ; XREF OUT: 0xFFF57842:loc_FFF57842
  FFF57839  4771              cmp     r7, r1
  FFF5783B  2A07              bgt.b   loc_FFF57842  ; XREF OUT: 0xFFF57842:loc_FFF57842
  FFF5783D  EF81              mov.l   r8, r1
  FFF5783F  39C6FF            bsr.w   sub_FFF57805  ; XREF OUT: 0xFFF57805:sub_FFF57805
loc_FFF57842:
  ; XREF IN: 0xFFF57830(Code_Near_Jump), 0xFFF57837(Code_Near_Jump), 0xFFF5783B(Code_Near_Jump)
  FFF57842  3F6803            rtsd    #0Ch, r6-r8
