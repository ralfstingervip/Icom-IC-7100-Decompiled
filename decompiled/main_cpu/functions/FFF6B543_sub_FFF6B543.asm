; ============================================================================
; Function: sub_FFF6B543
; Address:  0xFFF6B543 - 0xFFF6B59B (size=88 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF38EB4 (sub_FFF38E96) [Code_Near_Call]
; ============================================================================

sub_FFF6B543:
  ; XREF IN: 0xFFF38EB4(Code_Near_Call)
  FFF6B543  7EA6              push.l  r6
  FFF6B545  FB4210210000      mov.l   #byte_2110, r4  ; XREF OUT: 0x00002110:byte_2110
  FFF6B54B  F846FF            mov.l   #-1, [r4]
  FFF6B54E  FB4214210000      mov.l   #byte_2114, r4  ; XREF OUT: 0x00002114:byte_2114
  FFF6B554  F84600            mov.l   #0, [r4]
  FFF6B557  FB4284220000      mov.l   #byte_2284, r4  ; XREF OUT: 0x00002284:byte_2284
  FFF6B55D  5C45              movu.w  [r4], r5
  FFF6B55F  FB623A150100      mov.l   #byte_1153A, r6  ; XREF OUT: 0x0001153A:byte_1153A
  FFF6B565  EF54              mov.l   r5, r4
  FFF6B567  FD748404          div     #4, r4
  FFF6B56B  6344              mul     #4, r4
  FFF6B56D  4345              sub     r4, r5
  FFF6B56F  5B55              movu.b  r5, r5
  FFF6B571  75151E            mul     #1Eh, r5
  FFF6B574  4B56              add     r5, r6
  FFF6B576  B563              movu.b  14h[r6], r3
  FFF6B578  FB12591C0100      mov.l   #byte_11C59, r1  ; XREF OUT: 0x00011C59:byte_11C59
  FFF6B57E  EF62              mov.l   r6, r2
  FFF6B580  7F8F              smovf
  FFF6B582  6604              mov.l   #0, r4
  FFF6B584  B565              movu.b  14h[r6], r5
  FFF6B586  FB12591C0100      mov.l   #byte_11C59, r1  ; XREF OUT: 0x00011C59:byte_11C59
  FFF6B58C  FE0514            mov.b   r4, [r5, r1]
  FFF6B58F  FB42581C0100      mov.l   #byte_11C58, r4  ; XREF OUT: 0x00011C58:byte_11C58
  FFF6B595  F84439            mov.b   #39h, [r4] ; '9'
  FFF6B598  3F6601            rtsd    #4, r6-r6
