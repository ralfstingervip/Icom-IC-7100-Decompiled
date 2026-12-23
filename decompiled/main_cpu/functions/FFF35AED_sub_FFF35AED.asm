; ============================================================================
; Function: sub_FFF35AED
; Address:  0xFFF35AED - 0xFFF35B28 (size=59 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1C7FA (sub_FFF1C774) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF35ACD (sub_FFF35ACD) [Code_Near_Call]
; ============================================================================

sub_FFF35AED:
  ; XREF IN: 0xFFF1C7FA(Code_Near_Call)
  FFF35AED  6E68              pushm   r6-r8
  FFF35AEF  FB8217BC0000      mov.l   #byte_BC17, r8  ; XREF OUT: 0x0000BC17:byte_BC17
  FFF35AF5  EF81              mov.l   r8, r1
  FFF35AF7  39D6FF            bsr.w   sub_FFF35ACD  ; XREF OUT: 0xFFF35ACD:sub_FFF35ACD
  FFF35AFA  66A7              mov.l   #0Ah, r7
  FFF35AFC  754624            mov.l   #24h, r6 ; '$'
loc_FFF35AFF:
  ; XREF IN: 0xFFF35B0E(Code_Near_Jump)
  FFF35AFF  FF2186            add     r8, r6, r1
  FFF35B02  754324            mov.l   #24h, r3 ; '$'
  FFF35B05  EF82              mov.l   r8, r2
  FFF35B07  7F8F              smovf
  FFF35B09  716624            add     #24h, r6, r6 ; '$'
  FFF35B0C  6017              sub     #1, r7
  FFF35B0E  21F1              bne.b   loc_FFF35AFF  ; XREF OUT: 0xFFF35AFF:loc_FFF35AFF
  FFF35B10  FB42C8B10000      mov.l   #byte_B1C8, r4  ; XREF OUT: 0x0000B1C8:byte_B1C8
  FFF35B16  5845              movu.b  [r4], r5
  FFF35B18  FB4214BC0000      mov.l   #byte_BC14, r4  ; XREF OUT: 0x0000BC14:byte_BC14
  FFF35B1E  C345              mov.b   r5, [r4]
  FFF35B20  804D              mov.b   r5, 1[r4]
  FFF35B22  3C4201            mov.b   #1, 2[r4]
  FFF35B25  3F6803            rtsd    #0Ch, r6-r8
