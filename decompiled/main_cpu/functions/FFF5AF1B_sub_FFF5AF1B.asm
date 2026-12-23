; ============================================================================
; Function: sub_FFF5AF1B
; Address:  0xFFF5AF1B - 0xFFF5AF5B (size=64 bytes, chunks=1)
; Callers (6):
;   <- 0xFFF53607 (sub_FFF535CF) [Code_Near_Call]
;   <- 0xFFF53719 (sub_FFF53710) [Code_Near_Call]
;   <- 0xFFF53895 (sub_FFF537EE) [Code_Near_Call]
;   <- 0xFFF539FC (sub_FFF53958) [Code_Near_Call]
;   <- 0xFFF53ABA (sub_FFF53AA8) [Code_Near_Call]
;   <- 0xFFF5AE2F (sub_FFF5ACEE) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF5AEB1 (sub_FFF5AEB1) [Code_Near_Call]
; ============================================================================

sub_FFF5AF1B:
  ; XREF IN: 0xFFF53607(Code_Near_Call), 0xFFF53719(Code_Near_Call), 0xFFF53895(Code_Near_Call), 0xFFF539FC(Code_Near_Call), 0xFFF53ABA(Code_Near_Call), 0xFFF5AE2F(Code_Near_Call)
  FFF5AF1B  6E68              pushm   r6-r8
  FFF5AF1D  6605              mov.l   #0, r5
  FFF5AF1F  FB82ECEB0000      mov.l   #byte_EBEC, r8  ; XREF OUT: 0x0000EBEC:byte_EBEC
  FFF5AF25  C385              mov.b   r5, [r8]
  FFF5AF27  CB85D905          mov.b   r5, 5D9h[r8]
  FFF5AF2B  7547C8            mov.l   #-38h, r7
  FFF5AF2E  FB6244CF0000      mov.l   #byte_CF44, r6  ; XREF OUT: 0x0000CF44:byte_CF44
loc_FFF5AF34:
  ; XREF IN: 0xFFF5AF56(Code_Near_Jump)
  FFF5AF34  5861              movu.b  [r6], r1
  FFF5AF36  7551FF            cmp     #-1, r1
  FFF5AF39  2019              beq.b   loc_FFF5AF52  ; XREF OUT: 0xFFF5AF52:loc_FFF5AF52
  FFF5AF3B  5885              movu.b  [r8], r5
  FFF5AF3D  6215              add     #1, r5
  FFF5AF3F  C385              mov.b   r5, [r8]
  FFF5AF41  3970FF            bsr.w   sub_FFF5AEB1  ; XREF OUT: 0xFFF5AEB1:sub_FFF5AEB1
  FFF5AF44  6101              cmp     #0, r1
  FFF5AF46  200C              beq.b   loc_FFF5AF52  ; XREF OUT: 0xFFF5AF52:loc_FFF5AF52
  FFF5AF48  5A85D905          movu.b  5D9h[r8], r5
  FFF5AF4C  6215              add     #1, r5
  FFF5AF4E  CB85D905          mov.b   r5, 5D9h[r8]
loc_FFF5AF52:
  ; XREF IN: 0xFFF5AF39(Code_Near_Jump), 0xFFF5AF46(Code_Near_Jump)
  FFF5AF52  6216              add     #1, r6
  FFF5AF54  6017              sub     #1, r7
  FFF5AF56  21DE              bne.b   loc_FFF5AF34  ; XREF OUT: 0xFFF5AF34:loc_FFF5AF34
  FFF5AF58  3F6803            rtsd    #0Ch, r6-r8
