; ============================================================================
; Function: sub_FFF1AD00
; Address:  0xFFF1AD00 - 0xFFF1AD3A (size=58 bytes, chunks=1)
; Callers (18):
;   <- 0xFFF28377 (sub_FFF283D4) [Code_Near_Call]
;   <- 0xFFF31656 (sub_FFF315A4) [Code_Near_Call]
;   <- 0xFFF33FF2 (sub_FFF33F63) [Code_Near_Call]
;   <- 0xFFF5F51C (sub_FFF5F3E3) [Code_Near_Call]
;   <- 0xFFF61EA2 (sub_FFF61E86) [Code_Near_Call]
;   <- 0xFFF61EB0 (sub_FFF61E86) [Code_Near_Call]
;   <- 0xFFF61EBB (sub_FFF61E86) [Code_Near_Call]
;   <- 0xFFF61EC9 (sub_FFF61E86) [Code_Near_Call]
;   <- 0xFFF61ED4 (sub_FFF61E86) [Code_Near_Call]
;   <- 0xFFF61EF1 (sub_FFF61EDB) [Code_Near_Call]
;   <- 0xFFF61EFD (sub_FFF61EDB) [Code_Near_Call]
;   <- 0xFFF61F0B (sub_FFF61EDB) [Code_Near_Jump]
;   <- 0xFFF6CD4B (sub_FFF6CCDE) [Code_Near_Call]
;   <- 0xFFF6CD58 (sub_FFF6CCDE) [Code_Near_Call]
;   <- 0xFFF6CD63 (sub_FFF6CCDE) [Code_Near_Call]
;   <- 0xFFF6CD76 (sub_FFF6CCDE) [Code_Near_Call]
;   <- 0xFFF6CD92 (sub_FFF6CCDE) [Code_Near_Call]
;   <- 0xFFF6CDA5 (sub_FFF6CCDE) [Code_Near_Call]
; ============================================================================

sub_FFF1AD00:
  ; XREF IN: 0xFFF28377(Code_Near_Call), 0xFFF31656(Code_Near_Call), 0xFFF33FF2(Code_Near_Call), 0xFFF5F51C(Code_Near_Call), 0xFFF61EA2(Code_Near_Call), 0xFFF61EB0(Code_Near_Call), 0xFFF61EBB(Code_Near_Call), 0xFFF61EC9(Code_Near_Call), ... (+10)
  FFF1AD00  7EA6              push.l  r6
  FFF1AD02  660F              mov.l   #0, r15
  FFF1AD04  66A6              mov.l   #0Ah, r6
  FFF1AD06  2E2B              bra.b   loc_FFF1AD31  ; XREF OUT: 0xFFF1AD31:loc_FFF1AD31
loc_FFF1AD08:
  ; XREF IN: 0xFFF1AD33(Code_Near_Jump)
  FFF1AD08  5824              movu.b  [r2], r4
  FFF1AD0A  755463            cmp     #63h, r4 ; 'c'
  FFF1AD0D  2B06              ble.b   loc_FFF1AD13  ; XREF OUT: 0xFFF1AD13:loc_FFF1AD13
  FFF1AD0F  661F              mov.l   #1, r15
  FFF1AD11  2E24              bra.b   loc_FFF1AD35  ; XREF OUT: 0xFFF1AD35:loc_FFF1AD35
loc_FFF1AD13:
  ; XREF IN: 0xFFF1AD0D(Code_Near_Jump)
  FFF1AD13  EF45              mov.l   r4, r5
  FFF1AD15  FC2365            div     r6, r5
  FFF1AD18  715530            add     #30h, r5, r5 ; '0'
  FFF1AD1B  FD2015            mov.b   r5, [r1+]
  FFF1AD1E  EF45              mov.l   r4, r5
  FFF1AD20  FC2365            div     r6, r5
  FFF1AD23  4F65              mul     r6, r5
  FFF1AD25  4354              sub     r5, r4
  FFF1AD27  714530            add     #30h, r4, r5 ; '0'
  FFF1AD2A  FD2015            mov.b   r5, [r1+]
  FFF1AD2D  6212              add     #1, r2
  FFF1AD2F  6013              sub     #1, r3
loc_FFF1AD31:
  ; XREF IN: 0xFFF1AD06(Code_Near_Jump)
  FFF1AD31  6103              cmp     #0, r3
  FFF1AD33  21D5              bne.b   loc_FFF1AD08  ; XREF OUT: 0xFFF1AD08:loc_FFF1AD08
loc_FFF1AD35:
  ; XREF IN: 0xFFF1AD11(Code_Near_Jump)
  FFF1AD35  EFF1              mov.l   r15, r1
  FFF1AD37  3F6601            rtsd    #4, r6-r6
