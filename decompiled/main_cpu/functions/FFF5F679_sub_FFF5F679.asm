; ============================================================================
; Function: sub_FFF5F679
; Address:  0xFFF5F679 - 0xFFF5F6C0 (size=71 bytes, chunks=1)
; Callers (5):
;   <- 0xFFF4308A (sub_FFF4308A) [Code_Near_Call]
;   <- 0xFFF5F73E (sub_FFF5F6C0) [Code_Near_Jump]
;   <- 0xFFF5F776 (sub_FFF5F6C0) [Code_Near_Jump]
;   <- 0xFFF5F77B (sub_FFF5F6C0) [Code_Near_Jump]
;   <- 0xFFF5F789 (sub_FFF5F6C0) [Code_Near_Jump]
; Callees (1):
;   -> 0xFFF0068C (sub_FFF0068C) [Code_Near_Call]
; ============================================================================

sub_FFF5F679:
  ; XREF IN: 0xFFF4308A(Code_Near_Call)
  FFF5F679  FB523A150100      mov.l   #byte_1153A, r5  ; XREF OUT: 0x0001153A:byte_1153A
  FFF5F67F  6604              mov.l   #0, r4
  FFF5F681  C354              mov.b   r4, [r5]
  FFF5F683  FB5260130000      mov.l   #byte_1360, r5  ; XREF OUT: 0x00001360:byte_1360
  FFF5F689  C354              mov.b   r4, [r5]
  FFF5F68B  8554              mov.b   r4, 14h[r5]
  FFF5F68D  EF45              mov.l   r4, r5
  FFF5F68F  FB4220140000      mov.l   #byte_1420, r4  ; XREF OUT: 0x00001420:byte_1420
  FFF5F695  E345              mov.l   r5, [r4]
  FFF5F697  FB623B160100      mov.l   #byte_1163B, r6  ; XREF OUT: 0x0001163B:byte_1163B
  FFF5F69D  FB7221160100      mov.l   #byte_11621, r7  ; XREF OUT: 0x00011621:byte_11621
def_FFF5F6BE:
  ; XREF IN: 0xFFF5F6B3(Code_Near_Jump), 0xFFF5F73E(Code_Near_Jump), 0xFFF5F776(Code_Near_Jump), 0xFFF5F77B(Code_Near_Jump)
  FFF5F6A3  F87400            mov.b   #0, [r7]; jumptable FFF5F6BE default case
loc_FFF5F6A6:
  ; XREF IN: 0xFFF5F789(Code_Near_Jump)
  FFF5F6A6  6661              mov.l   #6, r1
  FFF5F6A8  05E40FFA          bsr.a   sub_FFF0068C  ; XREF OUT: 0xFFF0068C:sub_FFF0068C
  FFF5F6AC  CC75              mov.b   [r7], r5
  FFF5F6AE  6015              sub     #1, r5
  FFF5F6B0  75552F            cmp     #2Fh, r5; switch with an invalid jump table
  FFF5F6B3  24F0              bgtu.b  def_FFF5F6BE; jumptable FFF5F6BE default case  ; XREF OUT: 0xFFF5F6A3:def_FFF5F6BE
  FFF5F6B5  FBE2B0FBF9FF      mov.l   #jpt_FFF5F6BE, r14  ; XREF OUT: 0xFFF9FBB0:jpt_FFF5F6BE
  FFF5F6BB  FE55EE            mov.w   [r5, r14], r14
  FFF5F6BE  7F4E              bra.l   r14; switch jump
