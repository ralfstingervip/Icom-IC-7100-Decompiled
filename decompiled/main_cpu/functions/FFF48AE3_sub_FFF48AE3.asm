; ============================================================================
; Function: sub_FFF48AE3
; Address:  0xFFF48AE3 - 0xFFF48B30 (size=77 bytes, chunks=1)
; Callers (7):
;   <- 0xFFF48B45 (sub_FFF48B30) [Code_Near_Call]
;   <- 0xFFF48BC3 (sub_FFF48B30) [Code_Near_Call]
;   <- 0xFFF48BE0 (sub_FFF48BC9) [Code_Near_Call]
;   <- 0xFFF48E2C (sub_FFF48E07) [Code_Near_Call]
;   <- 0xFFF49031 (sub_FFF49014) [Code_Near_Call]
;   <- 0xFFF4903D (sub_FFF49014) [Code_Near_Call]
;   <- 0xFFF49049 (sub_FFF49014) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF48627 (sub_FFF48627) [Code_Near_Call]
; ============================================================================

sub_FFF48AE3:
  ; XREF IN: 0xFFF48B45(Code_Near_Call), 0xFFF48BC3(Code_Near_Call), 0xFFF48BE0(Code_Near_Call), 0xFFF48E2C(Code_Near_Call), 0xFFF49031(Code_Near_Call), 0xFFF4903D(Code_Near_Call), 0xFFF49049(Code_Near_Call)
  FFF48AE3  6E6B              pushm   r6-r11
  FFF48AE5  5B36              movu.b  r3, r6
  FFF48AE7  EF29              mov.l   r2, r9
  FFF48AE9  EF1A              mov.l   r1, r10
  FFF48AEB  F81400            mov.b   #0, [r1]
  FFF48AEE  EF21              mov.l   r2, r1
  FFF48AF0  EF62              mov.l   r6, r2
  FFF48AF2  EF4B              mov.l   r4, r11
  FFF48AF4  3933FB            bsr.w   sub_FFF48627  ; XREF OUT: 0xFFF48627:sub_FFF48627
  FFF48AF7  6216              add     #1, r6
  FFF48AF9  EF18              mov.l   r1, r8
  FFF48AFB  EF91              mov.l   r9, r1
  FFF48AFD  5B62              movu.b  r6, r2
  FFF48AFF  7547FF            mov.l   #-1, r7
  FFF48B02  3925FB            bsr.w   sub_FFF48627  ; XREF OUT: 0xFFF48627:sub_FFF48627
  FFF48B05  7558FF            cmp     #-1, r8
  FFF48B08  2023              beq.b   loc_FFF48B2B  ; XREF OUT: 0xFFF48B2B:loc_FFF48B2B
  FFF48B0A  7551FF            cmp     #-1, r1
  FFF48B0D  201E              beq.b   loc_FFF48B2B  ; XREF OUT: 0xFFF48B2B:loc_FFF48B2B
  FFF48B0F  718501            add     #1, r8, r5
  FFF48B12  4351              sub     r5, r1
  FFF48B14  5B16              movu.b  r1, r6
  FFF48B16  6106              cmp     #0, r6
  FFF48B18  2013              beq.b   loc_FFF48B2B  ; XREF OUT: 0xFFF48B2B:loc_FFF48B2B
  FFF48B1A  5BBB              movu.b  r11, r11
  FFF48B1C  FC17B6            min     r11, r6
  FFF48B1F  5B52              movu.b  r5, r2
  FFF48B21  5B67              movu.b  r6, r7
  FFF48B23  4B92              add     r9, r2
  FFF48B25  EF73              mov.l   r7, r3
  FFF48B27  EFA1              mov.l   r10, r1
  FFF48B29  7F8F              smovf
loc_FFF48B2B:
  ; XREF IN: 0xFFF48B08(Code_Near_Jump), 0xFFF48B0D(Code_Near_Jump), 0xFFF48B18(Code_Near_Jump)
  FFF48B2B  EF71              mov.l   r7, r1
  FFF48B2D  3F6B06            rtsd    #18h, r6-r11
