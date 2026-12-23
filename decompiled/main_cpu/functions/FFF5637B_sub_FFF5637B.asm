; ============================================================================
; Function: sub_FFF5637B
; Address:  0xFFF5637B - 0xFFF563B5 (size=58 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF56430 (sub_FFF5640D) [Code_Near_Call]
;   <- 0xFFF5644C (sub_FFF5640D) [Code_Near_Call]
; ============================================================================

sub_FFF5637B:
  ; XREF IN: 0xFFF56430(Code_Near_Call), 0xFFF5644C(Code_Near_Call)
  FFF5637B  5B33              movu.b  r3, r3
  FFF5637D  6103              cmp     #0, r3
  FFF5637F  17                beq.s   loc_FFF56386  ; XREF OUT: 0xFFF56386:loc_FFF56386
  FFF56380  6113              cmp     #1, r3
  FFF56382  2013              beq.b   loc_FFF56395  ; XREF OUT: 0xFFF56395:loc_FFF56395
  FFF56384  2E30              bra.b   loc_FFF563B4  ; XREF OUT: 0xFFF563B4:loc_FFF563B4
loc_FFF56386:
  ; XREF IN: 0xFFF5637F(Code_Near_Jump)
  FFF56386  5825              movu.b  [r2], r5
  FFF56388  B02B              movu.b  1[r2], r3
  FFF5638A  7615E803          mul     #3E8h, r5
  FFF5638E  63A3              mul     #0Ah, r3
  FFF56390  FF2453            add     r5, r3, r4
  FFF56393  2E1A              bra.b   loc_FFF563AD  ; XREF OUT: 0xFFF563AD:loc_FFF563AD
loc_FFF56395:
  ; XREF IN: 0xFFF56382(Code_Near_Jump)
  FFF56395  5824              movu.b  [r2], r4
  FFF56397  B02D              movu.b  1[r2], r5
  FFF56399  7614E803          mul     #3E8h, r4
  FFF5639D  7615F401          mul     #1F4h, r5
  FFF563A1  FD749503          divu    #3, r5
  FFF563A5  6255              add     #5, r5
  FFF563A7  FD74950A          divu    #0Ah, r5
  FFF563AB  4B54              add     r5, r4
loc_FFF563AD:
  ; XREF IN: 0xFFF56393(Code_Near_Jump)
  FFF563AD  FD8845            shlr    #8, r4, r5
  FFF563B0  C315              mov.b   r5, [r1]
  FFF563B2  801C              mov.b   r4, 1[r1]
loc_FFF563B4:
  ; XREF IN: 0xFFF56384(Code_Near_Jump)
  FFF563B4  02                rts
