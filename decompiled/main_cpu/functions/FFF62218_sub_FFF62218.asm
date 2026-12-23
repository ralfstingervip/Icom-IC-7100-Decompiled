; ============================================================================
; Function: sub_FFF62218
; Address:  0xFFF62218 - 0xFFF62244 (size=44 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF6224D (sub_FFF62244) [Code_Near_Jump]
;   <- 0xFFF622E3 (sub_FFF62277) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF6200A (sub_FFF6200A) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9CED0: "--.--.---'- ---.--.---'-"
; ============================================================================

sub_FFF62218:
  ; XREF IN: 0xFFF6224D(Code_Near_Jump), 0xFFF622E3(Code_Near_Call)
  FFF62218  6E68              pushm   r6-r8
  FFF6221A  EF38              mov.l   r3, r8
  FFF6221C  EF26              mov.l   r2, r6
  FFF6221E  FB22D0CEF9FF      mov.l   #asc_FFF9CED0, r2; "--.--.---'- ---.--.---'-"  ; XREF OUT: 0xFFF9CED0:asc_FFF9CED0
  FFF62224  754318            mov.l   #18h, r3
  FFF62227  EF17              mov.l   r1, r7
  FFF62229  7F8F              smovf
  FFF6222B  5865              movu.b  [r6], r5
  FFF6222D  7555FF            cmp     #-1, r5
  FFF62230  2011              beq.b   loc_FFF62241  ; XREF OUT: 0xFFF62241:loc_FFF62241
  FFF62232  5885              movu.b  [r8], r5
  FFF62234  7555FF            cmp     #-1, r5
  FFF62237  12                beq.s   loc_FFF62241  ; XREF OUT: 0xFFF62241:loc_FFF62241
  FFF62238  EF71              mov.l   r7, r1
  FFF6223A  EF62              mov.l   r6, r2
  FFF6223C  EF83              mov.l   r8, r3
  FFF6223E  39CCFD            bsr.w   sub_FFF6200A  ; XREF OUT: 0xFFF6200A:sub_FFF6200A
loc_FFF62241:
  ; XREF IN: 0xFFF62230(Code_Near_Jump), 0xFFF62237(Code_Near_Jump)
  FFF62241  3F6803            rtsd    #0Ch, r6-r8
