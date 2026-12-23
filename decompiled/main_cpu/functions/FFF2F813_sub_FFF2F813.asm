; ============================================================================
; Function: sub_FFF2F813
; Address:  0xFFF2F813 - 0xFFF2F87B (size=104 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF3013A (sub_FFF3006C) [Code_Near_Call]
;   <- 0xFFF306BC (sub_FFF30325) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF2BE21 (sub_FFF2BE21) [Code_Near_Call]
;   -> 0xFFF1B387 (sub_FFF1B387) [Code_Near_Call]
; ============================================================================

sub_FFF2F813:
  ; XREF IN: 0xFFF3013A(Code_Near_Call), 0xFFF306BC(Code_Near_Call)
  FFF2F813  6E68              pushm   r6-r8
  FFF2F815  711613            add     #13h, r1, r6
  FFF2F818  EF17              mov.l   r1, r7
  FFF2F81A  EF61              mov.l   r6, r1
  FFF2F81C  66D3              mov.l   #0Dh, r3
  FFF2F81E  754220            mov.l   #20h, r2 ; ' '
  FFF2F821  7F88              sstr.b
  FFF2F823  717801            add     #1, r7, r8
  FFF2F826  EF81              mov.l   r8, r1
  FFF2F828  754312            mov.l   #12h, r3
  FFF2F82B  754220            mov.l   #20h, r2 ; ' '
  FFF2F82E  7F88              sstr.b
  FFF2F830  FB521DD60000      mov.l   #byte_D61D, r5  ; XREF OUT: 0x0000D61D:byte_D61D
  FFF2F836  F55648            btst    #6, 48h[r5].b
  FFF2F839  213F              bne.b   loc_FFF2F878  ; XREF OUT: 0xFFF2F878:loc_FFF2F878
  FFF2F83B  EF61              mov.l   r6, r1
  FFF2F83D  FB22C2340000      mov.l   #byte_34C2, r2  ; XREF OUT: 0x000034C2:byte_34C2
  FFF2F843  6683              mov.l   #8, r3
  FFF2F845  7F8F              smovf
  FFF2F847  EF81              mov.l   r8, r1
  FFF2F849  FB222FD60000      mov.l   #byte_D62F, r2  ; XREF OUT: 0x0000D62F:byte_D62F
  FFF2F84F  754312            mov.l   #12h, r3
  FFF2F852  7F8F              smovf
  FFF2F854  39CDC5            bsr.w   sub_FFF2BE21  ; XREF OUT: 0xFFF2BE21:sub_FFF2BE21
  FFF2F857  EF13              mov.l   r1, r3
  FFF2F859  EF81              mov.l   r8, r1
  FFF2F85B  754212            mov.l   #12h, r2
  FFF2F85E  0529BBFE          bsr.a   sub_FFF1B387  ; XREF OUT: 0xFFF1B387:sub_FFF1B387
  FFF2F862  6101              cmp     #0, r1
  FFF2F864  1F                bne.s   loc_FFF2F86B  ; XREF OUT: 0xFFF2F86B:loc_FFF2F86B
  FFF2F865  F87401            mov.b   #1, [r7]
  FFF2F868  3F6803            rtsd    #0Ch, r6-r8
loc_FFF2F86B:
  ; XREF IN: 0xFFF2F864(Code_Near_Jump)
  FFF2F86B  FB421AD60000      mov.l   #byte_D61A, r4  ; XREF OUT: 0x0000D61A:byte_D61A
  FFF2F871  B04D              movu.b  1[r4], r5
  FFF2F873  6105              cmp     #0, r5
  FFF2F875  FCD070            sceq.b  [r7]
loc_FFF2F878:
  ; XREF IN: 0xFFF2F839(Code_Near_Jump)
  FFF2F878  3F6803            rtsd    #0Ch, r6-r8
