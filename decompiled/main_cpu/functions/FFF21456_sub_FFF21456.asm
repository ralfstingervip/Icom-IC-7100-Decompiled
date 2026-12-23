; ============================================================================
; Function: sub_FFF21456
; Address:  0xFFF21456 - 0xFFF2148C (size=54 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF2156A (sub_FFF21546) [Code_Near_Call]
;   <- 0xFFF25BF3 (sub_FFF25BF3) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF0E479 (sub_FFF0E479) [Code_Near_Call]
; ============================================================================

sub_FFF21456:
  ; XREF IN: 0xFFF2156A(Code_Near_Call), 0xFFF25BF3(Code_Near_Call)
  FFF21456  7EA6              push.l  r6
  FFF21458  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF2145E  FB42EAD50000      mov.l   #byte_D5EA, r4  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF21464  B25E              movu.b  9[r5], r6
  FFF21466  F54707            btst    #7, 7[r4].b
  FFF21469  15                beq.s   loc_FFF2146E  ; XREF OUT: 0xFFF2146E:loc_FFF2146E
  FFF2146A  6606              mov.l   #0, r6
  FFF2146C  2E1B              bra.b   loc_FFF21487  ; XREF OUT: 0xFFF21487:loc_FFF21487
loc_FFF2146E:
  ; XREF IN: 0xFFF21469(Code_Near_Jump)
  FFF2146E  6136              cmp     #3, r6
  FFF21470  2904              blt.b   loc_FFF21474  ; XREF OUT: 0xFFF21474:loc_FFF21474
  FFF21472  6606              mov.l   #0, r6
loc_FFF21474:
  ; XREF IN: 0xFFF21470(Code_Near_Jump)
  FFF21474  B241              movu.b  8[r4], r1
  FFF21476  64F1              and     #0Fh, r1
  FFF21478  0501D0FE          bsr.a   sub_FFF0E479  ; XREF OUT: 0xFFF0E479:sub_FFF0E479
  FFF2147C  FB32BEB5F9FF      mov.l   #unk_FFF9B5BE, r3  ; XREF OUT: 0xFFF9B5BE:unk_FFF9B5BE
  FFF21482  FEC135            movu.b  [r1, r3], r5
  FFF21485  5356              and     r5, r6
loc_FFF21487:
  ; XREF IN: 0xFFF2146C(Code_Near_Jump)
  FFF21487  5B61              movu.b  r6, r1
  FFF21489  3F6601            rtsd    #4, r6-r6
