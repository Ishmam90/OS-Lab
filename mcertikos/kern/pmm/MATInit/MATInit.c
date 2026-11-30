#include <lib/debug.h>
#include <lib/types.h>
#include "import.h"

#define PAGESIZE     4096
#define VM_USERLO    0x40000000
#define VM_USERHI    0xF0000000
#define VM_USERLO_PI (VM_USERLO / PAGESIZE)
#define VM_USERHI_PI (VM_USERHI / PAGESIZE)

/**
 * The initialization function for the allocation table AT.
 * It contains two major parts:
 * 1. Calculate the actual physical memory of the machine, and sets the number
 *    of physical pages (NUM_PAGES).
 * 2. Initializes the physical allocation table (AT) implemented in the MATIntro layer
 *    based on the information available in the physical memory map table.
 *    Review import.h in the current directory for the list of available
 *    getter and setter functions.
 */
void pmem_init(unsigned int mbi_addr)
{
    unsigned int nps;

    // TODO [Lab 1]: Define your local variables here.
    nps = 0;

    // Calls the lower layer initialization primitive.
    // The parameter mbi_addr should not be used in the further code.
    devinit(mbi_addr);
    mem_spinlock_init();

    unsigned int size = get_size(); //it gives number of memory ranges

    /**
     * Calculate the total number of physical pages provided by the hardware and
     * store it into the local variable nps.
     * Hint: Think of it as the highest address in the ranges of the memory map table,
     *       divided by the page size.
     */
    // TODO [Lab 1]
    //It walks through every row of the BIOS memory map one by one. It calculates the end address of each row (start + length) and keeps track of the highest number it sees.
    //This loop is necessary because the kernel needs to know exactly how much physical memory the machine has.
    for(unsigned int i = 0; i < size; i++){
        unsigned int end = get_mms(i) + get_mml(i);

        if(end > nps)  nps = end;
    }

    nps /= PAGESIZE;

    set_nps(nps);  // Setting the value computed above to NUM_PAGES.

    /**
     * Initialization of the physical allocation table (AT).
     *
     * In CertiKOS, all addresses < VM_USERLO or >= VM_USERHI are reserved by the kernel.
     * That corresponds to the physical pages from 0 to VM_USERLO_PI - 1,
     * and from VM_USERHI_PI to NUM_PAGES - 1.
     * The rest of the pages that correspond to addresses [VM_USERLO, VM_USERHI)
     * can be used freely ONLY IF the entire page falls into one of the ranges in
     * the memory map table with the permission marked as usable.
     *
     * Hint:
     * 1. You have to initialize AT for all the page indices from 0 to NPS - 1.
     * 2. For the pages that are reserved by the kernel, simply set its permission to 1.
     *    Recall that the setter at_set_perm also marks the page as unallocated.
     *    Thus, you don't have to call another function to set the allocation flag.
     * 3. For the rest of the pages, explore the memory map table to set its permission
     *    accordingly. The permission should be set to 2 only if there is a range
     *    containing the entire page that is marked as available in the memory map table.
     *    Otherwise, it should be set to 0. Note that the ranges in the memory map are
     *    not aligned by pages, so it may be possible that for some pages, only some of
     *    the addresses are in a usable range. Currently, we do not utilize partial pages,
     *    so in that case, you should consider those pages as unavailable.
     */
    // TODO [Lab 1]
    for(unsigned int i = 0; i < nps; i++){//Go through every page. For each page, check every memory row. Once we figure out if the page is usable or not based on those rows, we set the permission for that page
        if(i < VM_USERLO_PI || i >= VM_USERHI_PI)   at_set_perm(i, 1);
        else{
            unsigned int usable = 0;
            
            for(unsigned int j = 0 ; j < size; j++){ //For our current page i, we now have to check the BIOS memory map to see if there is actual RAM there. We use j to loop through every row of the BIOS memory map.
                if (is_usable(j)){    
                    unsigned int start = get_mms(j);
                    unsigned int end = get_mml(j) + start;

                    if(start <= i * PAGESIZE && (i+1) * PAGESIZE <= end){
                        usable = 1;
                        break;
                    }
                }
            }

            if(usable)  at_set_perm(i, 2);
            else        at_set_perm(i, 0);
        }
    }
}
